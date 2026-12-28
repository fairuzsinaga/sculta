# Commands

> Run from the repository root. Sources: `CONTRIBUTING.md`, `README.md`, `package.json`,
> `.github/workflows/ci.yml` and script headers. When a command here disagrees with those files, they win.
> **None of the build or test commands were executed when this page was written.** Tick them off as you
> confirm them.

## Setup

| Need | Detail |
|---|---|
| Rust | 1.82 or newer (`Cargo.toml`). `mise.toml` selects stable; CI uses stable |
| WASM target | `rustup target add wasm32-unknown-unknown` |
| `wasm-opt` | From Binaryen. The build skips it silently when missing, and the bundle comes out larger |
| Node.js | 18 or newer (`package.json`); CI uses 22 |
| Python 3 | Budget and path scripts use the standard library only |
| C compiler | Needed for the `jpeg` feature, which `--all-features` turns on |
| Nix (optional) | `flake.nix` defines a dev shell |

`npm run build:wasm` uses POSIX shell syntax. On Windows, run it from a POSIX shell environment.

## Everyday

| Purpose | Command |
|---|---|
| Build the CLI and MCP server | `cargo build --release` |
| Test the default crates | `cargo test` |
| Test one crate | `cargo test --locked -p sculta-lang` |
| Test one file | `cargo test --locked -p sculta-core --test boolean_seams` |
| Build an opt-in crate | `cargo build --release -p sculta-server` |
| Start a work folder | `bash icm/scripts/next-change.sh <slug>` |

Plain `cargo build` and `cargo test` cover only `default-members`: core, lang, cli and mcp. Name the
other crates with `-p`.

## CI checks

These are the jobs in `.github/workflows/ci.yml`.

| Job | Command |
|---|---|
| Clippy | `cargo clippy --locked --workspace --all-targets --all-features -- -D warnings` |
| Rust tests | `cargo test --locked --no-fail-fast --profile ci -p sculta-core -p sculta-lang -p sculta-cli -p sculta-mcp -p sculta-server -p sculta-print -p sculta-cad -p sculta-sheet -p sculta-fem -- --skip test_10000_fuzzed_modeling_operations_zero_crashes_zero_nans` |
| WASM and npm | `npm run build:wasm && npm test` |
| WASM budget | `python3 scripts/check_budgets.py --wasm wasm/sculta.wasm` |
| Local paths | `python3 scripts/check_local_paths.py` |
| Release build | `cargo build --locked --release -p sculta-cli -p sculta-mcp` |
| Native and MCP budgets | `python3 scripts/check_budgets.py --native target/release/sculta --mcp target/release/sculta-mcp` |
| STEP verification | `uv run --python 3.12 --with cadquery-ocp python bench/verify_occt_step.py --suite` |

The native size ceiling is set for the Linux x86_64 binary, so a result from another platform is only a
hint.

## Not run by CI

| Check | Command | Run it when you change |
|---|---|---|
| Long fuzz test | `cargo test --locked -p sculta-core --test fuzz_invariants` | The mesh kernel |
| Tear model tests | `npm run test:tear` (needs the dev dependency; `tear.pins.json` names Bun as its runner) | Sessions, transactions, exports |
| Printing end-to-end | `python3 tests/e2e/run_e2e.py` (needs release binaries, including `sculta-print`) | `crates/sculta-print` |
| Python API | `python3 -m unittest discover -s python/tests -v` | `python/` or CLI output formats |
| CSG timing | `python3 bench/csg_bench.py --baseline <old binary>` | Booleans |
| CSG result parity | `python3 bench/csg_parity.py --baseline <old binary>` | Booleans |
| Kernel benchmark | `python3 bench/autoresearch_runner.py --dry-run --metric weld --reps 3` | Kernel or renderer speed |
| Example planners | `python3 -m unittest discover -s examples/goal-planner -v` (needs binaries from four projects) | `examples/` |

`bench/eval_*.py` scripts call paid language models. Do not run them without the maintainer's approval.
