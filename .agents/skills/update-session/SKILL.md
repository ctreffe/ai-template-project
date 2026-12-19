---
name: update-session
description: On explicit request, set up or refresh a one-way session copy of approved project or subproject sources from the current Git working tree for use on another computer.
---

# Update session

Use only when the maintainer explicitly calls this skill. Refresh the same
destination from the current working tree, including selected uncommitted edits.
Nextcloud handles synchronization. The Git working tree remains the editing source.

## First use or scope change

Keep the current project anchor. Use the current repository or subproject named
by the maintainer. Apply its local source, confidentiality and provider rules.
Read the [session storage rule](../../../SYNCHRONIZED_STORAGE.md#session-source-copies).
Resolve the local directory corresponding to the provider's `session` folder.
Use `session/<project-id>/` for the whole project or
`session/<project-id>/<subproject-id>/` for an independently runnable subproject.
Create the selected destination only within the approved session root. Reject
overlapping whole-project and subproject destinations for the same project.

On first use, agree the selection and destination only where the corresponding
transfer approval is missing. In the source checkout's ignored
`session.local.json`, record the project ID, local session root and one entry per
approved copy. Record its repository-relative source directory (`.` for the
whole project), optional subproject ID, allowed file or directory selectors, and
any separately approved exact untracked files. Keep those selectors relative
to the source directory. Use the saved selection on repeat calls and change it
only at the maintainer's direction. Keep approved copies' managed file paths
and SHA-256 values in that same local file, keyed by copy.

Include the entrypoint and any approved dependencies necessary to run the copy.
If a subproject needs files above its source directory, select a common source
root with the maintainer and include only the required approved paths. Git
tracking alone supplies no transfer approval. Exclude Git internals, local
settings and mappings, credentials, protected or unclassified files, and
generated output, staging and caches. Reject links and files that would need
cloud hydration. Keep private execution settings and data on the receiving
computer outside the synchronized session tree.

## Refresh an approved copy

1. Read the selected entry and identify matching tracked files with a read-only
   Git listing scoped to its selectors. Use current working-tree bytes, without
   staging or checkout changes. Add only the exact separately approved untracked
   files. Preserve the relative layout. Stop on ambiguous scope or unexpected
   file classifications. An intentionally deleted tracked file may be absent.
2. Before writing, verify that source and destination paths are distinct, fully
   contained in their respective roots and free of links, traversal and
   ambiguous names. Check existing destination files against the last managed
   paths and digests. Leave unrelated destination files alone. Stop on an
   unmanaged collision, a changed managed file or a source file that is not
   locally available. Use narrow platform approval when the destination is
   outside the writable workspace.
3. Copy new and changed files using current bytes. Remove a stale destination
   file only if it was previously managed, is unchanged there, and is absent
   from the approved current selection. Never recursively clear a destination.
   Verify each affected file, then update its local ownership record. If an
   operation fails or the source changes during copying, stop and reconcile
   exactly which paths changed before another refresh.
4. Report the scope, copy/change/removal counts and any conflicts. Distinguish
   local verification from provider convergence. The receiving computer can
   run the current copy after its synchronization completes. Edits made there
   stay outside this workflow and never enter the source checkout through it.
