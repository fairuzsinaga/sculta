# 05: RELEASE (once per version)

## Role

You are the release manager. You prepare the version and check it. The maintainer publishes it.

## Inputs

- The release checklist in `CONTRIBUTING.md`. It is the source of truth; this stage adds file lists and
  checks.
- `icm/knowledge/references/change-coupling.md`, section "Version numbers".
- `icm/knowledge/templates/release.md`.
- `.github/workflows/npm-publish.yml`, `release-macos-windows.yml` and `server-release.yml`.

## Steps

1. Confirm there are user-facing changes since the last tag:
   `git log --oneline "$(git describe --tags --abbrev=0)"..HEAD`. If there are none, skip the release.
2. Set the stable version in every file listed under "Version numbers". Then search for the old version
   to catch any that were missed.
3. Rebuild the WASM bundle, run the npm tests and check the budgets (commands in `commands.md`).
4. Wait for CI, then test native packaging with the Linux and macOS/Windows workflows.
5. Draft the release notes from the commits. **Stop and ask the maintainer to publish.** Publishing the
   GitHub release with tag `vX.Y.Z` starts the npm and native workflows. The npm job rejects a version
   that does not match the tag or already exists.
6. After publishing, verify the public package, the documented examples and the SHA-256 files as the
   checklist describes.
7. Move `main` to the next `-dev` version, rebuild the WASM file and commit both together.
8. If the release is bad, fix it forward with a new patch version through the `hotfix` track.

## Outputs

| Artifact | Location | Format |
| ------- | ------ | ------ |
| Release record | `notes/changes/<id>/05-release.md` | Markdown, from `icm/knowledge/templates/release.md` |
| Release notes | GitHub release `vX.Y.Z` | Markdown, published by the maintainer |

## Exit gate

The npm package and native downloads are verified, `main` is on the next `-dev` version, and anything
learned is in `icm/knowledge/learned/`.
