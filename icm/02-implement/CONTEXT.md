# 02: IMPLEMENT (code and tests)

## Role

You are the developer. You make the smallest change that satisfies the design and leave a test behind
that fails without it.

## Inputs

- `notes/changes/<id>/01-design.md`, or `00-brief.md` on the `small` track.
- `icm/knowledge/_config/conventions.md` and `icm/knowledge/_config/commands.md`.
- The area file for the crate you are editing.

## Steps

1. For a bug, write the failing test first. The area file says where tests for that crate live.
2. Work through the tasks in order, matching the surrounding code.
3. After each task, run the narrow check for the crate you changed, for example:

   ```bash
   cargo test --locked -p sculta-core --test boolean_seams
   cargo clippy --locked -p sculta-core --all-targets -- -D warnings
   ```

4. Update everything that `icm/knowledge/references/change-coupling.md` lists for this kind of change.
5. If core, language or `sculta-wasm` changed, rebuild the WASM bundle before running npm tests. They load
   the committed `wasm/sculta.wasm` and would otherwise test old code.
6. If the design turns out to be wrong, go back to `01-design` and record why.
7. Commit only when asked. Use the commit style in `conventions.md`.

## Outputs

| Artifact | Location | Format |
| ------- | ------ | ------ |
| Code and tests | `crates/`, `bin/`, `lib/`, `tests/` and coupled files | Source |
| Implementation notes | `notes/changes/<id>/02-implement.md` | Markdown, from `icm/knowledge/templates/implement.md` |

## Exit gate

All tasks are done or listed as deferred, new behaviour has a test, the narrow checks pass, and coupled
files are updated.
