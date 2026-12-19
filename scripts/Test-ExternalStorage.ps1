[CmdletBinding()]
param(
    [string]$ProjectPath,
    [Parameter(Mandatory = $true)][string]$ProjectId,
    [string[]]$RelativeFile = @(),
    [hashtable]$ExpectedSha256 = @{},
    [string]$WorkUnit
)

# Only exact, already authorized files. No discovery, download or provider API.
$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($ProjectPath)) {
    $configurationPath = Join-Path (Split-Path $PSScriptRoot -Parent) 'storage.local.json'
    if (-not (Test-Path -LiteralPath $configurationPath -PathType Leaf)) {
        throw 'Configure storage.local.json or supply an approved ProjectPath.'
    }
    $configuration = Get-Content -LiteralPath $configurationPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($null -eq $configuration -or $configuration.project_root -isnot [string] -or
        [string]::IsNullOrWhiteSpace($configuration.project_root)) {
        throw 'storage.local.json requires one nonempty absolute project_root.'
    }
    $ProjectPath = $configuration.project_root
}
if ($ProjectId -notmatch '\A[a-zA-Z0-9][a-zA-Z0-9_-]{0,63}\z') {
    throw 'Use a non-sensitive project ID containing 1-64 letters, digits, underscores or hyphens.'
}
if (-not [IO.Path]::IsPathRooted($ProjectPath) -or
    $ProjectPath -match '^[\\/]{2}' -or
    $ProjectPath -match '(^[a-zA-Z]:[^\\/]|[<>|?*])') {
    throw 'Select an absolute local project directory; network and device paths are unsupported.'
}
try { $root = [IO.Path]::GetFullPath($ProjectPath) }
catch { throw 'Invalid local project directory.' }
if ([IO.Path]::DirectorySeparatorChar -eq '\' -and
    $ProjectPath -notmatch '\A[a-zA-Z]:[\\/][^:]*\z') {
    throw 'Select a fully qualified local drive path without alternate streams.'
}

# TVDR-0102. Check the storage boundary before touching any marker.
$projectDirectory = [IO.DirectoryInfo]::new($root)
$area = $projectDirectory.Parent
if ($root -match '(^|[\\/])restricted[. ]*([\\/]|$)') {
    throw 'The operator area is outside ordinary storage.'
}
$inSync = $null -ne $area -and $area.Name -ceq 'sync' -and
    $projectDirectory.Name -ceq $ProjectId

if ($PSBoundParameters.ContainsKey('WorkUnit') -and (
    $WorkUnit -notmatch '\A[a-zA-Z0-9](?:[a-zA-Z0-9 _-]{0,62}[a-zA-Z0-9_-])?\z' -or
    $WorkUnit -in @('input', 'materials', 'output', 'intake', 'restricted', 'temp',
        'CON', 'PRN', 'AUX', 'NUL', 'COM0', 'COM1', 'COM2', 'COM3', 'COM4', 'COM5',
        'COM6', 'COM7', 'COM8', 'COM9', 'LPT0', 'LPT1', 'LPT2', 'LPT3', 'LPT4',
        'LPT5', 'LPT6', 'LPT7', 'LPT8', 'LPT9'))) {
    throw 'Select one ordinary work-unit folder by its exact name.'
}

$selected = @()
foreach ($relative in $RelativeFile) {
    $normalized = $relative.Replace('\', '/')
    $segments = @($normalized.Split('/'))
    if ($normalized -match '[:<>|?*]' -or
        @($segments | Where-Object {
            $_ -in @('', '.', '..') -or $_ -match '[. ]\z'
        }).Count -gt 0 -or
        @($segments | Where-Object {
            $_ -match '^(CON|PRN|AUX|NUL|COM[0-9]|LPT[0-9])(\.|$)'
        }).Count -gt 0) {
        throw 'Select an exact relative file without traversal or device names.'
    }
    # Outside the ordinary sync tree retain the original independent-source policy.
    if (-not $inSync -and (
        $normalized -match '\Ainput/(intake|restricted)(/|$)' -or
        ($WorkUnit -and @($segments | Where-Object { $_ -in @('intake', 'restricted', 'temp', '.git', '.codex', '.aws') }).Count -gt 0) -or
        $normalized -notmatch '\A(input/|materials/|output/).+\z')) {
        throw 'Use an approved file role for independent locations.'
    }
    $selected += $normalized
}
foreach ($key in $ExpectedSha256.Keys) {
    if ($key -notin $selected -or
        [string]$ExpectedSha256[$key] -notmatch '\A[0-9a-fA-F]{64}\z') {
        throw 'Each expected SHA-256 must match an exact selected file and contain 64 hexadecimal digits.'
    }
}

function Get-LocalPathState {
    param([string]$Path)
    try {
        # Check parents first, without following a link to inspect its child.
        $parent = [IO.Directory]::GetParent($Path)
        if ($null -ne $parent) {
            $parentState = Get-LocalPathState -Path $parent.FullName
            if ($parentState -ne 'directory') { return $parentState }
        }
        $attributes = [IO.File]::GetAttributes($Path)
        # Offline, recall-on-open, recall-on-data-access: never hydrate here.
        if (([int]$attributes -band 0x441000) -ne 0) { return 'placeholder' }
        if (($attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
            return 'unsupported_reparse_point'
        }
        if (($attributes -band [IO.FileAttributes]::Directory) -ne 0) {
            return 'directory'
        }
        return 'local_file'
    } catch [IO.FileNotFoundException] { return 'missing' }
    catch [IO.DirectoryNotFoundException] { return 'missing' }
    catch { return 'unavailable' }
}

$projectState = Get-LocalPathState -Path $root
if ($projectState -eq 'directory') {
    $marker = Join-Path $root 'PROJECT_ID.txt'
    $markerState = Get-LocalPathState -Path $marker
    if ($markerState -eq 'local_file') {
        try {
            if (([IO.FileInfo]$marker).Length -gt 256) {
                $projectState = 'invalid_marker'
            } else {
                $lines = [IO.File]::ReadAllLines($marker)
                if ($lines.Count -gt 0 -and $lines[0].Trim() -ceq $ProjectId) {
                    $projectState = 'verified'
                } else { $projectState = 'project_mismatch' }
            }
        } catch { $projectState = 'unavailable_marker' }
    } else { $projectState = 'marker_' + $markerState }
}

$selectionRoot = $root
if ($WorkUnit) { $selectionRoot = Join-Path $root $WorkUnit }

$results = @()
for ($index = 0; $index -lt $selected.Count; $index++) {
    $state = 'not_checked'
    $integrity = 'not_checked'
    if ($projectState -eq 'verified') {
        $filePath = Join-Path $selectionRoot $selected[$index]
        $state = Get-LocalPathState -Path $filePath
        if ($state -eq 'local_file' -and $ExpectedSha256.ContainsKey($selected[$index])) {
            try {
                $digest = (Get-FileHash -LiteralPath $filePath -Algorithm SHA256).Hash
                if ($digest -ieq $ExpectedSha256[$selected[$index]]) {
                    $integrity = 'match'
                } else { $integrity = 'mismatch' }
            } catch { $integrity = 'unavailable' }
        }
    }
    # Index identifies the caller's selection without printing paths or hashes.
    $results += [pscustomobject]@{
        Index = $index; Availability = $state; Integrity = $integrity
    }
}
[pscustomobject]@{
    Project = $projectState
    Files = $results
    SyncStatus = 'not_checked'
}
