# Release: v<X.Y.Z>

## Changes for users

- <change, with issue number>

## Before publishing

- [ ] Version set in every file listed in `icm/knowledge/references/change-coupling.md`
- [ ] No leftovers of the old version found by search
- [ ] WASM rebuilt, npm tests and budgets pass
- [ ] CI and native packaging workflows pass
- [ ] Maintainer approved publishing

## After publishing

- [ ] `npx -y sculta-3d@latest --version` prints the new version
- [ ] Documented examples pass against the registry tarball
- [ ] Native downloads and SHA-256 files checked
- [ ] `main` moved to the next `-dev` version

## Problems and lessons

- <item, or "none">
