# What must change together

> Taken from tests, `include_str!` uses and past commits. "Enforced" means a test or CI job fails if you
> forget. For the rest, the review stage is the only safeguard.

| When you change… | Also change | Enforced by |
|---|---|---|
| `Sculta-Pipe` syntax | `grammar/sculta_pipe.gbnf` | `crates/sculta-lang/tests/gbnf_grammar.rs`, for syntax used in repository scripts |
| An operator or its arguments | `op_usage_hint`, `SPEC_PIPE` or `spec_topic` in `crates/sculta-lang/src/lib.rs`; `docs/reference/language-and-formats.md` | Not enforced |
| A lint code | The "Lint codes" table in `docs/reference/cli.md` | `crates/sculta-core/tests/lint_codes_doc.rs` |
| A core MCP tool or argument | `tools_schema` in `crates/sculta-mcp/src/main.rs` **and** the tool list in `bin/sculta-mcp.mjs`; `docs/reference/apis.md` | Partly: tool count and size by `scripts/check_budgets.py`, behaviour by `tests/npm_smoke.mjs` |
| A CLI flag | `crates/sculta-cli/src/main.rs`, `bin/sculta.mjs`, `docs/reference/cli.md` | Partly: `tests/npm_smoke.mjs` |
| A JavaScript API | `lib/index.mjs`, `lib/edge.mjs`, `lib/index.d.ts`, `docs/reference/apis.md` | Partly: `tests/npm_smoke.mjs` |
| Core, language or WASM bridge code | Rebuild `wasm/sculta.wasm` before npm tests; commit it for a release | CI rebuilds its own copy |
| A script in `skills/sculta/SKILL.md` | Check that it evaluates in strict mode | `tests/npm_docs_examples.mjs` |
| A new workspace crate | `Cargo.toml`, the test command in `.github/workflows/ci.yml`, `docs/explanation/architecture.md` | Not enforced |
| A size or schema ceiling | `scripts/check_budgets.py`, rule 1 or 2 in `CONTRIBUTING.md`, a decision record | Not enforced |

## Version numbers

The `v0.5.1` release commit (`6b63c23`) changed these files:

- Manifests and lockfiles: `Cargo.toml`, `Cargo.lock`, `package.json`, `package-lock.json`
- Packaging: `python/pyproject.toml`, `packaging/aur/PKGBUILD`, `scripts/install.sh`, `scripts/install.ps1`
- Docs: `ROADMAP.md`, `docs/README.md`, `docs/how-to/deploy-http-server.md`, `docs/reference/apis.md`,
  `docs/reference/cli.md`, `docs/reference/language-and-formats.md`, `docs/tutorials/first-part.md`
- Bundle: `wasm/sculta.wasm`

The move to a `-dev` version (`b766d5b`) changed only the manifests, the lockfiles and the WASM bundle.
Published examples stay on the stable version.
