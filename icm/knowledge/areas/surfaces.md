# Area: surfaces (CLI, MCP, WASM, HTTP, Python)

Surfaces translate input and output. Geometry and language behaviour belong in the shared crates.

## Map

| Surface | Code | Reference doc |
|---|---|---|
| Native CLI `sculta` | `crates/sculta-cli/src/` | `docs/reference/cli.md` |
| Native MCP `sculta-mcp` | `crates/sculta-mcp/src/main.rs` | `docs/reference/apis.md` |
| WASM bridge | `crates/sculta-wasm/src/lib.rs` | `docs/reference/apis.md` |
| npm library | `lib/index.mjs`, `lib/edge.mjs`, `lib/workerd.mjs`, `lib/index.d.ts` | `docs/how-to/embed-wasm-js.md` |
| npm CLI and MCP | `bin/sculta.mjs`, `bin/sculta-mcp.mjs`, `bin/blend-bridge.mjs` | `docs/reference/cli.md` |
| HTTP server | `crates/sculta-server/src/main.rs`, `Dockerfile` | `docs/how-to/deploy-http-server.md` |
| Python wrappers | `sandbox/sculta.py`, `python/sculta_api/` | `docs/how-to/connect-ai-agents.md` covers the sandbox kit |
| Installers and packages | `scripts/install.sh`, `scripts/install.ps1`, `packaging/aur/PKGBUILD`, `flake.nix` | `README.md` |

## Keep true

- The npm CLI and MCP server are separate JavaScript implementations over WASM. A flag or tool argument
  added in Rust usually needs the same change in `bin/`, `lib/` and `lib/index.d.ts`. Commit `b0f605c`
  shows the full set.
- CLI exit codes are a public contract: `0` success, `1` script or file error, `2` bad arguments, `3`
  strict check failed.
- `lib/` has no top-level `node:` import on the edge path, so it can load in Workers and browsers.
- The server turns off file imports and lowers the statement limit for each request. Keep both.
- `--root`, `--fs-root` and `--no-fs` confine file access. A new path argument must respect them.

## Tests

- Rust: `crates/sculta-cli/tests/`, `crates/sculta-mcp/tests/`, and unit tests inside the MCP `main.rs`.
- npm: `tests/npm_smoke.mjs`, `tests/npm_docs_examples.mjs`, `tests/boolean_nudge_policy.mjs`. The smoke
  test also compares against `target/release/sculta-mcp` when that binary exists.
- Tear models: `tests/*.tear.ts` and `tests/native/`.
- Python: `python/tests/`.
