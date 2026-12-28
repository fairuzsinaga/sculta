# Definition of done

A change is done when every line that applies is true. The maintainer approves exceptions, and they are
recorded in `04-review.md`.

- [ ] Each acceptance criterion in the brief passes, with evidence in `03-test.md`.
- [ ] New or changed behaviour has a test that fails without the change.
- [ ] The CI checks in `icm/knowledge/_config/commands.md` pass, locally or in CI.
- [ ] Strict mode still rejects invalid geometry and rolls back. No check was loosened to get a pass.
- [ ] Native, WASM and MCP budgets hold, or a decision record explains the new ceiling.
- [ ] Core MCP still has four tools, and the Rust and JavaScript tool lists match.
- [ ] Files listed in `icm/knowledge/references/change-coupling.md` for this change were updated.
- [ ] User-visible changes appear in the reference docs.
- [ ] No credentials, personal data or home-directory paths in code, tests, docs or notes.
- [ ] Anything not run or left for later is written down.
