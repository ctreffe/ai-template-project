# Synchronized external project storage

The provider's desktop client exposes an ordinary local directory. These rules
integrate that directory with repository catalogs; they do not manage accounts,
sync files or prove remote convergence. Use `manage-external-storage` deliberately
for setup, connecting a host or diagnosing selected files. Routine use of an
already approved mapping does not require that skill or repeat setup.

## One ordinary project root

Copy storage.local.example.json to ignored storage.local.json and set project_root
once to the absolute ordinary synchronized project directory. Resolve file roles
within each work unit or directly at the root for a single unit. Use
sync:<project-id>/... references and verify PROJECT_ID.txt before use. Keep provider
operations and publication separate.

input/PATHS.local.md and materials/PATHS.local.md remain only for independent
source locations or endpoints. Do not duplicate the sync mapping. A missing,
conflicting or unavailable root stops dependent work; never discover cloud folders
or copy source files to make configuration appear ready. Domain-specific private
metadata pointers, conversation roots and protected worker state remain separate.

The existing Test-ExternalStorage.ps1 accepts an explicit ProjectPath, or reads
the configured root when that argument is omitted. It validates only the marker
and exact file selections. It performs no automatic hydration,
provider API or broad inventory is performed.

## Ordinary storage boundaries

Follow the [project layout](#host-protection-models-and-project-first-layout)
on every host. Keep each peer unit above its roles. Use `shared/` for
resources common to several units. Only single-unit projects may omit the unit.

This new external project area contains only content already approved for the
agent and the provider. Do not mirror repository `local`, `versioned`, `intake`
or `restricted` classifications as new external subfolders. Unclassified,
restricted and credential content stays outside this area. The rule does not
reclassify existing files or authorize access to a whole cloud account.
Never fall back to an old copy. Keep repository-only zones outside sync.
Prefer shallow document or subject folders above the file roles and
keep companion formats together. Follow
[document and subproject folders](REPOSITORY.md#document-and-subproject-folders)
for naming and technical exceptions; catalog identity and access remain unchanged.

For an optional separate restricted area and its approved readable metadata,
select `manage-restricted-storage` and [RESTRICTED_STORAGE.md](RESTRICTED_STORAGE.md).
Keep inaccessible contents outside this ordinary area. Its availability/hash
helper must not inspect denied paths. Setup/catalog results and invented-only
protection checks have independent outcomes and grant no source access.

Put a stable non-sensitive ID of 1–64 letters, digits, underscores or hyphens
on the first line of `PROJECT_ID.txt`; an optional format version follows.
Preserve existing markers. An identity mismatch requires resolution before use.

## Access inside sync

All files and folders under `CODEX/sync/` are accessible to Codex on both
host types, including existing and future files. List, search, read and hash
them without further approval. The task determines what to work on. This
rule supersedes file, project, catalog and sensitivity gates inside sync.
Mappings identify locations. They do not narrow access. Verify identity
before relying on a project or writing to it.

Keep operator-only synchronized files under `CODEX/restricted/<project-id>/`,
outside sync. Never extend sync access through a link, mount or reference
to another area. Repository zones, independent sources, protected runs,
handoffs and session copies keep their own rules. Preserve originals.
Access alone does not request deletion, execution, sharing or publication.

## Host protection decision

At setup, on resumption or before changing hosts, storage or access routes,
reuse the maintainer's intended use and current approved evidence. Check
local work and scratch, legacy copies, sync selection and alternative access
through mounts, tools or accounts. Use approved metadata or operator
confirmation only. Never inspect closed paths. A sandbox label, empty
scaffold or sync setting alone cannot prove isolation.

- **No local protection needed.** If protected content remains unreachable
  without an extra profile and no local protected work is planned, retain
  the current sandbox. Skip profile creation, selection and profile restart.
  This includes projects without external storage and verified selective sync.
- **Local protection needed.** If local protected work is planned or access
  depends on denies, retain or qualify the required profile before use. This
  also applies to mixed hosts with selective sync and local protected scratch.
  Cover closed repository paths and the whole local protected project root
  where present. Keep protected bindings with the operator.
- **Unresolved.** If evidence conflicts or is missing, keep dependent setup,
  cleanup and activation pending. Resolve the specific gap with the maintainer.

Record the outcome and basis without private details in the existing local
checkpoint. Preserve pending changes, recovery copies, existing denies and
stronger domain rules. Resolve a conflicting pending profile before proceeding.
Closed zones stay closed in every mode. Reassess before exposure changes,
without recurring checks at ordinary task entry. Git, runtime and required
workflow checks still apply in the actual environment.

## Host protection models and project-first layout

The maintainer selects a host protection model:

- **Local protection profile.** Approved repositories or synchronized storage
  may need local protection. Keep the protected project outside ordinary sync. The effective device profile must
  deny the whole protected project root `restricted/<project-id>/` when that
  root is present locally. Verify that boundary on each affected host.
- **Selective synchronization.** The maintainer selects what reaches the Codex
  host. Synchronize only approved working, handoff and session source areas. The protected
  area stays off that host.

For both models, use the same target structure for new and existing projects.
A provider root such as Nextcloud `CODEX` has these siblings:

| Area | Project path | Use |
| --- | --- | --- |
| Shared work | `sync/<project-id>/` | Approved ordinary project files, mapped as `project_root`. |
| Handoff | `move/<project-id>/` | Temporary approved packages, outside the ordinary project mapping. |
| Session sources | `session/<project-id>/` | On-demand copy of approved project sources for another computer. |
| Protected work | `restricted/<project-id>/` | Operator-only files. Deny the project root on a profile-protected host or exclude the branch from a selectively synchronized host. |

Use the same project ID and order in both ordinary and protected storage.
For a project with several peer documents, tasks or subprojects, place their
folders directly below the project, then use the established file roles:

```text
<area>/<project-id>/
    <work-unit>/
        input/
        materials/
        output/
```

A single-unit project can use those roles directly under its project folder.
Add only needed roles and preserve domain-specific source, review and output
rules. For ordinary storage, keep one `PROJECT_ID.txt` at the project root.
Use the work-unit folder's exact name in logical references, for example
`sync:project-a/guide-a/materials/figure.png`. Catalog owners, stable artifact
IDs and source provenance still apply. Keep `project_root` at the project
directory. Record the selected layout in the project guidance or local mapping
and use it for new work. Migrate existing stores by exact approved selection.
Preserve catalog IDs and checksums, update the corresponding references and
consumers, and verify the destination before retiring the old path. The
maintainer handles protected moves outside Codex and verifies access on each
host before using the protected destination.

Keep the handoff area separately approved and mapped. In `to-codex/`, the
maintainer provides approved files and selects the destination for an
authorized local move. In `to-restricted/`, Codex can prepare templates, empty
structures or other approved files. The maintainer reviews and moves them into
protected storage outside the Codex workflow. Add protected content only in
the protected area. Both handoff directions are Codex-readable; a folder drop
alone does not request work or authorize a move.

Before activation, verify the host's sync scope and any alternative Codex
access routes. A profile-protected host additionally requires evidence from
its effective profile. Keep the prior configuration usable until selected
paths, consumers and protection have been checked. Treat provider convergence
as a separate verification step.

For peer tasks and subprojects, keep their approved originals, working materials and selected outputs together by work unit.

## One catalog identity, different physical locations

Use the exact unit name, or `shared` for shared files. Omit `<work-unit>/`
only in single-unit projects.

| Artifact | Repository location when local | External location | Catalog owner |
| --- | --- | --- | --- |
| Unchanged approved original | `input/local/` | `sync:<project-id>/<work-unit>/input/<file>` | `input/CATALOG.md` |
| Created/transformed retained material | `materials/local/` | `sync:<project-id>/<work-unit>/materials/<file>` | `materials/CATALOG.md` |
| Research report or generated dataset | `materials/local/research/` | `sync:<project-id>/<work-unit>/materials/research/<file>` | Separate IDs in `materials/CATALOG.md` |
| Deliberately synchronized deliverable | Domain-specific `output/` | Optional `sync:<project-id>/<work-unit>/output/` | Existing deliverable record |

External catalogs use storage `external`, not `local` or `versioned`. Record one
actual location per retained artifact and keep its stable ID when an authorized
move changes location. Link transformations to the original input ID in `Based on`;
never modify an input in place or keep silently competing copies. Document
assignments use IDs; they do not duplicate source files. Repository source,
configuration, approved versioned assets and domain-specific maintained data
remain in their established repository locations. Do not synchronize `temp/`; keep it device-local. Preserve worktrees under the
[worktree contract](COLLABORATION.md#project-anchor-and-temporary-worktrees);
only designated intermediates are disposable. Cloud synchronization is not Git
history, backup or publication.

Versioned catalogs contain only safe logical references. Ignored storage.local.json maps the ordinary project root once. Separate
input/materials PATHS.local.md files describe independent sources only.
Never version concrete device paths, provider secrets or private share tokens.
Keep sensitive metadata in approved ignored storage. Record selected scope,
provider/write authority, conflict handling and backup responsibility in existing
project context or an appropriate decision; do not create a second catalog.

## Setup once; check only what the next operation needs

For setup, reuse supplied project identity and existing decisions; ask only for
missing project directory, permitted scope or a consequential conflict. Prepare
the proposed mapping/layout first. Create folders or transfer files only with
the exact required outside-write and provider authority. Do not copy existing
repository folders wholesale. Connecting another host normally changes only
its ignored mappings and verifies the existing project marker.

## Session source copies

Use [update-session](.agents/skills/update-session/SKILL.md) explicitly to copy
approved working-tree sources for a run on another computer. The whole-project
destination is `session/<project-id>/`. An independent subproject uses
`session/<project-id>/<subproject-id>/`. The usual `sync`, `move` and
`restricted` mappings stay separate from the session area.

Store the approved scope in ignored `session.local.json` in the source checkout.
Use `.` as the copy key for the whole project or a single folder name for a
subproject. The scope includes the selected source directory, selectors
relative to it, and any exact untracked files approved for the copy. The same
entry stores the managed paths and digests for detecting destination edits
and safely removing stale copies. For example, a whole-project selection can
start with:

```json
{
  "project_id": "example-project",
  "session_root": "<absolute path to the provider's local session folder>",
  "copies": {
    ".": {
      "source": ".",
      "include": ["report.Rproj", "_quarto.yml", "docs/"],
      "extra_files": [],
      "managed_files": {}
    }
  }
}
```

Open the copy after synchronization completes. On the receiving computer, keep
private runtime mappings, protected inputs and results, staging and caches
outside that copy. Render from a local execution directory when the workflow
cannot keep those writes outside the synchronized session tree. The skill
updates local files. The provider handles replication between computers.

## Routine writes in approved scope

An ordinary work request authorizes writing the requested files to an already
approved, mapped sync folder for files covered by that provider scope.
Proceed without a control word or repeat
confirmation. Use any platform approval required for the exact write.

Ask when write, provider or destination authority is missing or
unclear. Direct provider uploads, other external transfers, publication and
protected Git actions follow their separate approval rules.

For routine reads/writes, use known catalog IDs and exact mapped paths. Reuse
unchanged checks during the task; recheck after a device/path/classification
change, conflicting identity, unavailable file or evidence of concurrent edits.
Use targeted lookups or a broader sync inventory as the task requires.
Research uses [the material storage rule](materials/README.md#research-storage-and-reuse).

## Targeted local helper

```powershell
./scripts/Test-ExternalStorage.ps1 -ProjectPath '<absolute-project-directory>' `
    -ProjectId 'project-a' -RelativeFile 'input/source.pdf', 'materials/research/report.md'
```

In `sync/<project-id>/` exact project-relative selections can include
root catalogs and any nested folders. Folder names do not restrict access.
For independent paths the helper keeps its narrower role selectors.

For the work-unit layout, add `-WorkUnit 'guide-a'` and pass paths within that
unit, for example `-RelativeFile 'materials/figure.png'`. Use one exact folder
name of 1–64 ASCII letters, digits, spaces, underscores or hyphens, beginning
with a letter or digit and with no trailing space. Role, protected and reserved
device names are excluded. The marker stays at the project root. Hash keys are
relative to the selected unit when using `-WorkUnit`. A missing unit or file
does not fall back to a role-first path.

An empty selection checks only the marker. For a new material, verify the known
project/parent within approved scope; the new file is expected to be missing.
The helper checks existing file availability, not destination write permission.
It reads only the safe marker and selected metadata by default. Optional
`-ExpectedSha256` values must cover selected approved files; hashing reads content.
Traversal, UNC/device paths and linked destinations
are refused. Offline/recall flags return `placeholder`, not automatic hydration.
Unsupported provider paths need an operator check; there is no provider API fallback.

Outputs contain fixed statuses and selection indices, not paths, file contents
or hashes. `local_file` is local metadata evidence, not proof of remote sync or
conflict freedom. `SyncStatus` is `not_checked`; only separate reviewed provider
evidence supports a stronger statement. Avoid concurrent binary edits and path
replacement. Keep conflict handling and backup explicit; no automatic overwrite.
Only a concrete continuation dependency belongs in TASK_HANDOFF.md; general
task entry and initialization do not acquire mandatory storage checks.

## Repository boundary

Maintained source, configuration, tests and approved versioned assets stay in
the repository. External storage does not replace its authoritative project state.
