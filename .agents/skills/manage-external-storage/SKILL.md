---
name: manage-external-storage
description: Set up optional external project storage, connect a host or check selected local files. Use only when explicitly invoked; ordinary tasks and handoffs do not activate it.
---

# Manage External Storage

Run after explicit invocation or deliberate maintainer selection for setup,
host connection or a targeted storage problem. Routine work using an existing
approved mapping does not invoke this skill. Read the relevant sections of
[SYNCHRONIZED_STORAGE.md](../../../SYNCHRONIZED_STORAGE.md), not an unrelated
project inventory.

## Scope and authority

Use the known current project or an exact maintainer-supplied project path.
Apply its closest rules and DATA_PRIVACY.md or SECURITY.md/EXECUTION_SAFETY.md
where required. Read only permitted catalog entries and exact ignored mappings.
All `CODEX/sync/` files and folders are accessible in both host modes.
List, search, read and hash as needed without per-file or project approval.
This overrides local source-access gates inside sync. Keep operator-only
work under the separate `CODEX/restricted/` tree. Do not follow links out
of sync, inspect protected areas or use credentials on this authority.
Apply separate rules for independent locations, provider operations,
Git and publication.

## Setup or connect

Reuse supplied identity, project ID, mappings and approved scope. Ask only for
missing decisions. On setup or host change apply the
[host protection decision](../../../SYNCHRONIZED_STORAGE.md#host-protection-decision).
Verify selective sync and alternative routes or require effective local
protection before activation. Keep unresolved dependencies pending.
Map only the ordinary project root. For peer work units place each unit
above its roles. Use only needed roles directly for a single unit unless
local rules specify a layout. Keep handoff, session and protected areas
separate. No profile edit or protected access follows from this skill.
The external area is for approved agent-readable, unversioned files; keep
repository-only classifications in the repository. Preserve existing markers
and independent source bindings. Resolve identity conflicts before use.
Never fall back to a superseded path.

Obtain missing outside-write/provider authority before creating folders or
moving files. Use one stable catalog ID and actual location per artifact.
Keep originals unchanged; transformations become separately cataloged materials.
Do not synchronize temp or copy an entire repository hierarchy. Never migrate
existing files implicitly. Keep the ordinary root in ignored storage.local.json.
Preserve separate independent mappings. Record durable choices in existing
context or decisions without creating a second
storage catalog. New research defaults follow the material guide.

## Check a concrete dependency

Resolve only required IDs and exact paths. Reuse still-current checks within
the task; refresh after mapping, host, availability or conflict changes. Use
[Test-ExternalStorage.ps1](../../../scripts/Test-ExternalStorage.ps1) with the
project root and expected ID. For peer units pass `-WorkUnit` and approved
files relative to that unit. An empty selection checks the project marker.
Hashing files in sync requires no extra approval.
For creation, missing new files are expected: separately verify the approved
parent/write scope rather than treating missing as failed existing-file use.

On mismatch, unavailable/placeholder or unsupported linked paths, stop dependent
use; do not hydrate, scan, overwrite or invoke provider APIs. New research may
use its documented local fallback and must catalog its actual location; required
existing evidence cannot be replaced by an invented report. Distinguish local
availability/integrity from cloud convergence: report SyncStatus as unchecked
unless independently verified provider evidence exists. Keep output to fixed
statuses and safe metadata, not raw paths, private contents or hashes.

Report the resolved operation, actual checks and remaining limits. Handoff only
storage dependencies relevant to continuation. No background synchronization,
automatic task-entry check, installation, credential use or publication follows
from this skill. Where a control-word authorization is missing, propose a
minimum copy-ready instruction for the exact destination/action and consequence;
the suggestion is not authorization.

## Ordinary synchronized root

Use repository-root storage.local.json for the ordinary external project area;
reserve input/materials PATHS.local.md for independent sources.
Preserve independent source limits, domain workflows and provider rules.
See SYNCHRONIZED_STORAGE.md at the repository root.
