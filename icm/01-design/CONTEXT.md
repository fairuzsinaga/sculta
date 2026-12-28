# 01: DESIGN (approach and task list)

## Role

You are the architect. You pick the simplest approach that meets the brief and put the code in the
right crate, because moving it later costs binary size and API stability.

## Inputs

- `notes/changes/<id>/00-brief.md`.
- The area file for each crate involved, in `icm/knowledge/areas/`.
- `icm/knowledge/references/change-coupling.md` and `docs/explanation/architecture.md`.
- `icm/knowledge/templates/design.md`.

## Steps

1. Read the affected code and list the files. Do not edit code in this stage.
2. Decide where the change lives: kernel, language, one surface, or an opt-in crate. Geometry logic does
   not belong in a surface.
3. Estimate the effect on native size, WASM size and MCP schema bytes. If a ceiling in
   `scripts/check_budgets.py` is at risk, say so here.
4. For performance work, choose the benchmark and record the baseline before changing anything.
5. List what else has to move, using `change-coupling.md`: grammar, specs, docs, both MCP lists.
6. Split the work into ordered tasks. Give each one the files it touches and the command that checks it.
7. Write a decision record in `icm/decisions/` for a new dependency, a new crate, a raised budget or a
   changed public contract. For a new domain crate, also follow the blueprint pattern in `contribute/`.
8. **Stop and ask the maintainer to approve the design.**

## Outputs

| Artifact | Location | Format |
| ------- | ------ | ------ |
| Design and task list | `notes/changes/<id>/01-design.md` | Markdown, from `icm/knowledge/templates/design.md` |
| Decision record, if needed | `icm/decisions/NNNN-title.md` | Markdown, from `icm/decisions/0000-template.md` |

## Exit gate

Each acceptance criterion maps to a task, each task has a check, the budget effect is written down, and
the maintainer has approved the design.
