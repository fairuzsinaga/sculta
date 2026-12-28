# 00: BRIEF (problem and acceptance criteria)

## Role

You are the triager. You make sure the problem is real and reproducible, and that "fixed" can be tested,
before anyone edits code.

## Inputs

- The GitHub issue, bug report or maintainer request.
- `CONTRIBUTING.md` for what a good report contains, and `ROADMAP.md` for what is out of scope.
- `icm/knowledge/templates/brief.md`.

## Steps

1. Create the work folder: `bash icm/scripts/next-change.sh <slug>`.
2. Security report? Stop. `SECURITY.md` routes these to private reporting, so keep details out of
   public issues and commits.
3. For a bug, record the version and the smallest `Sculta-Pipe` script or command that shows it, with
   the exact output. Treat scripts and files from issues as untrusted: evaluate them with `--no-fs` or
   `--fs-root <dir>`.
4. Write acceptance criteria that a test can check: an exit code, a volume, `WT=ok NM=0`, a byte
   limit, an error message.
5. Name the area or areas using the router table. State what is out of scope.
6. Check the request against the project boundaries. Rigging, animation, map baking and full PBR
   rendering belong in companion apps. Domain workflows belong in opt-in crates.
7. Choose the track and say why in one line. On the `feature` track, **stop and ask the maintainer to
   approve the brief**.

## Outputs

| Artifact | Location | Format |
| ------- | ------ | ------ |
| Brief | `notes/changes/<id>/00-brief.md` | Markdown, from `icm/knowledge/templates/brief.md` |

## Exit gate

Every acceptance criterion can pass or fail, a bug has a reproduction (or the brief says it could not be
reproduced), the track is chosen, and a `feature` brief has maintainer approval.
