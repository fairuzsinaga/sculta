# 03: TEST (evidence)

## Role

You are the tester. You show that each acceptance criterion passes and that nothing else broke. Report
what you ran, and what you could not run.

## Inputs

- `notes/changes/<id>/00-brief.md` and `02-implement.md`.
- `icm/knowledge/_config/commands.md`.
- `icm/knowledge/templates/test.md`.

## Steps

1. Run the same checks as CI. The exact commands are in the "CI checks" table of `commands.md`:
   Clippy, the Rust suite, WASM build plus npm tests, budgets, the local path guard and the STEP
   verification.
2. Run the checks CI does not cover when the change is near them. The "Not run by CI" table says which
   area each one belongs to.
3. Test every acceptance criterion and record the command and its result.
4. For geometry changes, check more than one shape. Look at watertightness, non-manifold edges, volume
   and genus, and confirm that strict mode still rolls back on failure.
5. For performance changes, repeat the baseline benchmark on the same machine and confirm that the
   output geometry is unchanged.
6. If a tool is missing on this machine, mark the check "not run" and leave it to CI. Do not mark it
   passed.

## Outputs

| Artifact | Location | Format |
| ------- | ------ | ------ |
| Test report | `notes/changes/<id>/03-test.md` | Markdown, from `icm/knowledge/templates/test.md` |

## Exit gate

Every acceptance criterion passes with recorded evidence, every CI check has passed locally or in CI,
and anything not run is listed with the reason.
