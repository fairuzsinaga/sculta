# Area: language (`crates/sculta-lang`, `grammar/`)

`Sculta-Pipe` is the default dialect. `Sculta-DSL` is the compact positional one.

## Map

| File | Role |
|---|---|
| `crates/sculta-lang/src/pipeline.rs` | `Sculta-Pipe` parser and evaluator, operator dispatch |
| `crates/sculta-lang/src/pipe_expr.rs`, `bare_expr.rs` | Expression handling |
| `crates/sculta-lang/src/compact.rs` | `Sculta-DSL` |
| `crates/sculta-lang/src/repair.rs` | Turns a failed line into a verified corrected line |
| `crates/sculta-lang/src/lib.rs` | Public evaluation functions, `SPEC_PIPE`, `SPEC_COMPACT`, `op_usage_hint`, `spec_topic` |
| `grammar/sculta_pipe.gbnf` | Formal grammar, compiled into the crate with `include_str!` |

## Keep true

- The grammar accepts every script in the repository. If the parser learns new syntax, the grammar may
  need it too.
- `SPEC_PIPE` is loaded by agents and counts toward the MCP schema budget. Put niche operators in a
  `spec_topic` section instead.
- `repair.rs` runs only after normal evaluation has failed, and shows a fix only when the corrected line
  gets past the failure.
- A failed strict evaluation leaves the scene as it was.

## Adding an operator

1. Put the geometry in `sculta-core`.
2. Parse and dispatch it in `pipeline.rs`.
3. Add its signature to `op_usage_hint`, and to `SPEC_PIPE` or a `spec_topic` section.
4. Update `grammar/sculta_pipe.gbnf` if the syntax is new.
5. Document it in `docs/reference/language-and-formats.md`.
6. Add tests in `crates/sculta-lang/tests/`.

Commit `7b091fa` is a compact example that touches the evaluator, spec, grammar and tests together.

## Tests

`crates/sculta-lang/tests/`. Useful starting points: `gbnf_grammar.rs`, `error_fixes.rs`,
`lang_expressiveness.rs`, `operation_arguments.rs`, `validation.rs`, `fuzz_expressiveness.rs`.
