# Area: opt-in domain crates

These crates are workspace members outside `default-members`, so they add nothing to the core binaries.
CI still tests all of them.

| Crate | Purpose | Interfaces | Depends on |
|---|---|---|---|
| `crates/sculta-print` | 3D-printing checks, orientation, heatmaps, `.3mf` and `.step` export | Library, CLI, MCP (4 tools) | core, lang |
| `crates/sculta-cad` | STEP and NURBS import, workplanes, joints, CNC checks, ISO 286 fits | Library, CLI, MCP (8 tools) | core, lang |
| `crates/sculta-sheet` | Sheet-metal bends, flat patterns, folded solids | Library, CLI | core |
| `crates/sculta-fem` | Linear-elastic stress and deflection check | Library, CLI | core |

Background: `contribute/sculta-print.md`, `crates/sculta-cad/README.md`, and `contribute/sculta-ue.md` for the
planned Unreal Engine crate. Printing also uses the research data described in `research/README.md`.

## Keep true

- Core crates never depend on an addon.
- An addon may add functions to `sculta-core` only when they are general geometry. Check the budgets when
  it does.
- The four-tool limit applies to core `sculta-mcp`. Addon MCP servers are separate, and their tests assert
  their own tool counts.
- Checks for printing, machining and stress are engineering aids. Keep their assumptions and limits
  visible in the output and docs.

## Adding a crate

1. Agree on a blueprint in `contribute/` and a decision record in `icm/decisions/`.
2. Add it to `members` in `Cargo.toml`, not to `default-members`. Inherit the workspace lints.
3. Add it to the Rust test command in `.github/workflows/ci.yml`.
4. Add it to the table above and to `docs/explanation/architecture.md`.

## Tests

`crates/<crate>/tests/`. Printing also has an end-to-end suite in `tests/e2e/`, which CI does not run.
