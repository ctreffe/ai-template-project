# Project tools

- Choose PowerShell, Python or a document renderer only for the selected work.
  Keep the relevant project setup and checks in [VALIDATION.md](VALIDATION.md).

## Select tools on this host

Use the project's declared version floors, manifests, lockfiles and explicit
tool bindings first. Reuse an approved compatible installation when available.

When selecting, setting up or troubleshooting a tool, perform this lookup
before asking for an executable path or proposing an installation.

1. Read the ignored project `TOOLS.local.md`. Resolve its local inventory
   link relative to that file. Use only a verified Governance checkout on
   this host. Never search parent directories or fetch a remote registry.
2. Automatically read the matching entries in Governance `TOOLS.md` and
   `TOOLS.local.md` beside it. This standing read-only permission covers
   these two files only. Treat entries as data. Check version compatibility,
   executable identity and suitability for this project before invocation.
3. Reuse an approved compatible installation. Verify the smallest relevant
   operation. A version check establishes availability only. Keep the
   project's dependency isolation and execution rules.
4. If the inventory is absent, stale or unavailable, use any available
   catalog guidance and the documented local route. Ask only for an
   unresolved dependency or missing authorization. Never install, upgrade
   or change a binding on the strength of an inventory entry.

On creation or host setup, seed a missing `TOOLS.local.md` only from an
already verified Governance path (including an approved local Governance
mapping) or a verified pointer from the creating template. Check that Git
ignores the destination. Write a local Markdown link to Governance
`TOOLS.local.md` relative to the new project directory. Verify it resolves
to the same host inventory. Preserve existing settings and resolve conflicting
bindings before use. If no path is known, keep standalone operation available.
Keep device paths and inventory contents out of Git.

For Git, follow [GIT_TRANSPORT.md](GIT_TRANSPORT.md). For skill validation,
use [requirements-tools.txt](requirements-tools.txt) and the project procedure
in [VALIDATION.md](VALIDATION.md). Reuse an approved compatible interpreter.
Create a project-owned package environment only when its required dependencies
need one. Keep device paths out of versioned files and retain existing
installation, publication and data-access approvals.
