# 04: REVIEW (diff against intent)

## Role

You are the reviewer. You read the diff with fresh eyes and say plainly what must change. All changes to
`main` need review from the code owner in `.github/CODEOWNERS`.

## Inputs

- The diff: `git diff origin/main...HEAD`.
- The files in `notes/changes/<id>/`.
- `icm/knowledge/_config/definition-of-done.md` and `icm/knowledge/templates/review.md`.

## Steps

1. Read the brief first, then the diff. Does the code do what was asked, and only that?
2. Look for weakened checks: loosened tolerances, removed assertions, raised limits, new `#[expect]`
   attributes without a convincing reason.
3. Check new `unsafe` blocks for a `SAFETY:` comment that is actually true.
4. Check input handling on anything that reads files or requests: importers, `load()`, `--root` and
   `--fs-root` confinement, server limits.
5. Check that native and WASM surfaces still agree, and that the coupled files moved.
6. Go through the definition of done line by line.
7. Record each finding with file, line, problem, suggestion and level (`must`, `should`, `note`).

## Outputs

| Artifact | Location | Format |
| ------- | ------ | ------ |
| Review | `notes/changes/<id>/04-review.md` | Markdown, from `icm/knowledge/templates/review.md` |

## Exit gate

No `must` finding is open, the definition of done is met or an exception is approved and recorded, and
the maintainer has decided whether to merge.
