# 0001. Describe the development workflow with ICM

- **Status:** Proposed
- **Date:** 2026-12-28
- **Related:** branch `docs/icm-structure`

## Context

Much of Sculta's documentation explains how to use it. The knowledge needed to change it is spread across
`CONTRIBUTING.md`, CI, tests and commit history. Some links between files, such as the two MCP tool lists,
are easy to miss. New contributors and new agent sessions have to rediscover them.

## Decision

Add a root `CLAUDE.md` and an `icm/` folder with a router, six stages, area guides and shared references.
Existing files stay the source of truth and are linked, not copied.

Three choices follow from how this repository already works:

- **Work files go in `notes/changes/`.** `notes/` is already ignored by Git for this purpose. `docs/` ships
  in the npm package, so it is the wrong place for them.
- **Release is a separate track.** Versions bundle many changes, so a change ends at review.
- **Planning is part of design.** A separate planning stage would add a file without adding a decision.

## Consequences

- A new session can find the right crate, commands and coupled files from a few short pages.
- `icm/` has to be updated when commands, crates or CI change.
- Work files exist only on the machine that made them. Lasting decisions must be copied into
  `icm/decisions/` or the docs.
- `AGENTS.md` carries a one-line pointer to `CLAUDE.md`, so tools that read only that file find this guide.

## Alternatives

| Option | Why not |
|---|---|
| Put this in `AGENTS.md` | It ships to users and is loaded into their agents' context |
| Extend `CONTRIBUTING.md` | It would grow long, and outside contributors mostly need the issue rules |
| Commit work files under `docs/changes/` | They would be published to npm |
