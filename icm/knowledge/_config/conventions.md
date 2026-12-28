# Conventions

> Observed in the code and history at `v0.5.1`. Changing one needs a decision record in `icm/decisions/`.

## Where code goes

| Kind of code | Place |
|---|---|
| Geometry, invariants, rendering, formats | `crates/sculta-core/src/` |
| Parsing, evaluation, language specs, error repair | `crates/sculta-lang/src/` |
| Flags, protocol handling, request limits | The surface: `sculta-cli`, `sculta-mcp`, `sculta-server`, `sculta-wasm`, `bin/`, `lib/` |
| Domain workflows | An opt-in crate that is a workspace member but not in `default-members` |
| Plans for future addons | `contribute/` |
| Private working notes | `notes/` (ignored by Git and by the grammar test) |

## Rust

| Topic | Convention | Source |
|---|---|---|
| Lints | Clippy `all` plus extra rules, shared through `[workspace.lints]`; CI treats warnings as errors | `Cargo.toml` |
| Errors | Return `Result`. `unwrap()` is linted outside tests | `Cargo.toml`, `clippy.toml` |
| Suppressions | `#[expect(..., reason = "...")]`, not `#[allow]` | `Cargo.toml` |
| `unsafe` | One operation per block, each with a `SAFETY:` comment | `Cargo.toml` |
| Leftovers | `todo!`, `dbg!` and wildcard imports are linted | `Cargo.toml` |
| Formatting | CI has no `cargo fmt` check. Do not reformat files you are not changing | `.github/workflows/ci.yml` |
| Tests | Integration tests in `crates/<crate>/tests/`, named after the behaviour | Existing files |

## Files and docs

- Tracked files must not contain a personal home-directory path. `scripts/check_local_paths.py` fails CI
  on them. Use a generic path such as `/path/to/project`.
- Every Markdown code block fenced as `sculta` is parsed by `crates/sculta-lang/tests/gbnf_grammar.rs`,
  except in hidden folders, `target/`, `node_modules/`, `notes/` and `caulker/`. Use a `text` fence for fragments and deliberately wrong code.
- Text is English.

## Git

| Topic | Convention |
|---|---|
| Commits | Mostly Conventional Commits with a crate or area scope: `fix(lang): …`, `feat(core,lang): …`. Common types: `fix`, `feat`, `docs`, `test`, `chore`, `perf` |
| Issue links | Issue numbers in parentheses at the end: `(#859)` |
| Branches | A type prefix and a short name: `feat/error-fix-hints`, `fix/clippy-357`, `docs/security-policy` |
| Review | `.github/CODEOWNERS` assigns every file to `@wrong-nebula` |
| Versions | `main` carries the next `-dev` version between releases; stable versions are tagged `vX.Y.Z` |
