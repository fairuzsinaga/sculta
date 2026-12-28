# CLAUDE.md: developing Sculta (Layer 0, identity)

> Always loaded. It answers "where am I?". Next, open [`icm/CONTEXT.md`](icm/CONTEXT.md) to find out where to go.
>
> This file is for people and agents **changing this repository**. To **use** Sculta to make 3D
> models, read [`AGENTS.md`](AGENTS.md) or [`skills/sculta/SKILL.md`](skills/sculta/SKILL.md) instead.

## What this is

Sculta is a headless 3D polyhedral modeling engine in Rust, built for AI agents. Scripts in the
`Sculta-Pipe` language are parsed by `sculta-lang`, executed by the `sculta-core` mesh kernel, and
returned as verified watertight geometry, renders and exports. The same two crates sit behind a native
CLI, a stdio MCP server, an npm/WASM package (`sculta-3d`) and an optional HTTP server. Printing, CAD,
sheet-metal and FEM features live in separate opt-in crates.

The repository uses ICM (Interpretable Context Methodology): numbered folders under `icm/` describe
the stages of a change, and each stage names what to read, what to do and when to move on.

## Rules

1. **Outside contributors use issues only.** Pull requests are disabled ([`CONTRIBUTING.md`](CONTRIBUTING.md)).
   The stages below are for maintainers, and for anyone working in their own fork.
2. **Commit, push, tag or publish only when asked.** Publishing a GitHub release triggers the npm and
   native binary workflows, and a published npm version cannot be reused.
3. **Never loosen a check to get a pass.** Strict mode must keep rejecting invalid solids and rolling
   back. Size and schema ceilings in `scripts/check_budgets.py` change only by an explicit decision.
4. **Keep core small.** Domain workflows go in an opt-in crate outside `default-members`. A new
   dependency in `sculta-core` or `sculta-lang` needs a decision record.
5. **Core MCP stays at four tools** (`eval`, `inspect`, `tx`, `export`). Niche operator help goes in
   on-demand topics.
6. **Native and WASM behave the same.** The MCP tool list exists twice, in Rust and in JavaScript. See
   [`change-coupling.md`](icm/knowledge/references/change-coupling.md) for everything that moves together.
7. **`docs/`, `AGENTS.md`, `llms.txt` and `skills/sculta/SKILL.md` ship in the npm package.** Write them for
   users. Working notes go in `notes/`, which Git ignores.

## Stage map

```
icm/00-brief/      → what is wrong or missing, and how we will know it is fixed
icm/01-design/     → approach, affected crates, budget impact, task list
icm/02-implement/  → code and tests
icm/03-test/       → the checks CI runs, plus the ones it does not
icm/04-review/     → read the diff against the brief and the definition of done
icm/05-release/    → once per version, not once per change
```

## Tracks

| Track | Use it for | Stages |
|---|---|---|
| `feature` | New behaviour, new operators, performance work, a new crate | 00 → 01 → 02 → 03 → 04 |
| `small` | A clear bug, a docs fix, a test-only change | 00 (a few lines) → 02 → 03 → 04 |
| `hotfix` | A published version is broken | 02 → 03 → 04 → 05, then write 00 |
| `release` | Shipping a version | 05 |

## How to start

1. Read [`icm/knowledge/learned/lessons.md`](icm/knowledge/learned/lessons.md), then [`icm/CONTEXT.md`](icm/CONTEXT.md).
2. Pick a track. Open the area file for the crate you will touch.
3. Create the work folder with `bash icm/scripts/next-change.sh <slug>`.
4. Follow the stage files in order. Stop for approval where a stage says so.

When the maintainer corrects you, or a command fails for a reason not written down here, add a line to
`icm/knowledge/learned/log.tsv` straight away.

## Context layers (load only what you need)

| Layer | File | Question | Load it |
|---|---|---|---|
| 0 | `CLAUDE.md` | Where am I? | Always |
| 1 | `icm/CONTEXT.md` | Where do I go? | At the start of a change |
| 2 | `icm/NN-stage/CONTEXT.md` | What does this stage require? | On entering the stage |
| 3 | `icm/knowledge/`, `docs/`, `contribute/` | What are the rules and facts? | When a stage points there |
| 4 | `notes/changes/NNN-slug/` | What has been done so far? | When resuming a change |
