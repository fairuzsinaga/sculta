# Known gaps

> Found while surveying the repository at `v0.5.1`. Nothing here has been fixed. Remove a line once it is
> resolved.

## Docs that disagree with the code or each other

| Topic | What the files say | What to trust |
|---|---|---|
| Number of crates | `docs/explanation/architecture.md`, `docs/README.md` and `README.md` say six | `Cargo.toml` lists ten; print, cad, sheet and fem are missing from the architecture page |
| MCP schema size | `docs/explanation/architecture.md`: 723 tokens, limit 800. `CONTRIBUTING.md`: 3,767 B, 1,241 tokens. `README.md`: 3,842 B, 1,265 tokens | The limit in `scripts/check_budgets.py` (4,200 B), and a fresh measurement |
| Binary size | `AGENTS.md`, `ROADMAP.md` and `llms.txt`: about 1.7 MB native, 0.8 MB WASM. `README.md`: 5.7–7.2 MB native, 2.96 MB WASM | `scripts/check_budgets.py`, and a fresh measurement |

## Needs a maintainer's answer

- The committed `wasm/sculta.wasm` is 3,333,279 bytes, above the 3,200,000-byte ceiling. CI and the npm
  workflow rebuild the file first, so this does not show what users receive. A build without `wasm-opt`
  would explain it, but that is a guess.
- The Tear models, printing end-to-end suite and Python API tests are not in any workflow. It is unclear
  whether they are run by hand before a release.
- There is no `CHANGELOG.md`. Release notes appear to live only in GitHub releases.
- The build and test commands in `icm/knowledge/_config/commands.md` have not been run from this guide.
