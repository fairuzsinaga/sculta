# Router (Layer 1)

> Signposts only. Details live in the files this page points to.

## By stage

| If you want to… | Go to |
|---|---|
| Triage an issue or describe a change | `icm/00-brief/CONTEXT.md` |
| Choose an approach and split it into tasks | `icm/01-design/CONTEXT.md` |
| Write code and tests | `icm/02-implement/CONTEXT.md` |
| Prove that it works and stays within budget | `icm/03-test/CONTEXT.md` |
| Review a diff | `icm/04-review/CONTEXT.md` |
| Ship a version | `icm/05-release/CONTEXT.md` |

## By area

| If the change touches… | Read |
|---|---|
| Meshes, booleans, bevels, UVs, rendering, import/export (`crates/sculta-core`) | `icm/knowledge/areas/kernel.md` |
| Syntax, operators, error hints, specs, grammar (`crates/sculta-lang`, `grammar/`) | `icm/knowledge/areas/language.md` |
| CLI, MCP, WASM, JavaScript, HTTP, Python wrappers | `icm/knowledge/areas/surfaces.md` |
| Printing, CAD, sheet metal, FEM, or a new domain crate | `icm/knowledge/areas/addons.md` |
| User docs, agent docs, benchmarks, research data | `icm/knowledge/areas/docs-and-bench.md` |

## Tracks

- `feature`: 00 → 01 → 02 → 03 → 04
- `small`: 00 (a few lines) → 02 → 03 → 04
- `hotfix`: 02 → 03 → 04 → 05, then write 00
- `release`: 05, once per version

Stages can repeat. A failed check in `03-test` or a blocking finding in `04-review` goes back to
`02-implement`. A finding that changes the approach goes back to `01-design`.

## Shared references

- Commands, and which of them CI runs: `icm/knowledge/_config/commands.md`
- Conventions found in the code and history: `icm/knowledge/_config/conventions.md`
- Definition of done: `icm/knowledge/_config/definition-of-done.md`
- What must change together: `icm/knowledge/references/change-coupling.md`
- Stale docs and unknowns: `icm/knowledge/references/known-gaps.md`
- Work-file templates: `icm/knowledge/templates/`
- Decision records: `icm/decisions/`
- How the system fits together: `docs/explanation/architecture.md`
- Direction and planned addons: `ROADMAP.md`, `contribute/README.md`
