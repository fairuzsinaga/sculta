# Area: docs, benchmarks and research

## Who reads what

| Files | Reader | Ships in npm |
|---|---|---|
| `README.md`, `docs/tutorials/`, `docs/how-to/`, `docs/reference/`, `docs/explanation/` | Users | Yes |
| `AGENTS.md`, `llms.txt`, `skills/sculta/SKILL.md`, `docs/agent-setup.md` | Agents that use Sculta | Yes |
| `docs/PHASE*.md`, `docs/*_REPORT.md`, `docs/AUTORESEARCH_HILLCLIMB.md` | Historical record | Yes |
| `CONTRIBUTING.md`, `ROADMAP.md`, `SECURITY.md`, `contribute/` | Contributors | No |
| `CLAUDE.md`, `icm/` | Maintainers and their agents | No |
| `bench/`, `research/`, `notebooks/`, `examples/` | Engineers reproducing results | No |

`docs/README.md` is the index. Add new user docs there.

## Keep true

- Recipes in `skills/sculta/SKILL.md` run against the packed npm package in `tests/npm_docs_examples.mjs`.
- The lint-code table in `docs/reference/cli.md` must match the codes in the source.
  `crates/sculta-core/tests/lint_codes_doc.rs` checks both directions.
- `AGENTS.md`, `llms.txt` and `SKILL.md` are loaded into model context. Every added line costs users tokens.
- Archived reports describe the version they measured. Do not update their numbers.
- A new benchmark claim names the machine, the version, the baseline and the script that produced it.
- Files in `bench/results/` are raw evidence. Add new ones instead of editing old ones.

`bench/README.md` lists the benchmark scripts and their Python requirements.
