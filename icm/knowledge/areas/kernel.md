# Area: mesh kernel (`crates/sculta-core`)

The kernel owns geometry and every guarantee about it. Start with `docs/explanation/architecture.md`,
which covers the transaction lifecycle, localized booleans and units.

## Map

| Topic | Files, relative to `crates/sculta-core/src/` |
|---|---|
| Scene, snapshots, undo, observations | `scene.rs`, `scene/preview.rs`, `op_cache.rs` |
| Mesh storage and checks | `mesh.rs`, `invariants.rs`, `repair.rs`, `boundary.rs` |
| Booleans | `boolean.rs`, `boolean/boxes.rs`, `cdt.rs`, `bvh4.rs`, `sdf_blend.rs` |
| Modeling operations | `ops.rs`, `primitives.rs`, `bevel_pro.rs`, `curves.rs`, `deform.rs`, `sketch2d.rs`, `remesh.rs` |
| Selection and measurement | `selector.rs`, `spatial.rs`, `features.rs` |
| UVs | `uv.rs`, `uv_policy.rs` |
| Rendering | `render.rs`, `render/` |
| Import, export, conversion | `import.rs`, `export.rs`, `convert.rs`, `step_brep.rs`, `formats/`, `units.rs` |
| File access limits | `fs_roots.rs` |

`crates/sculta-core/vendor/fastlibjpeg/` is third-party C code with its own license. It is compiled only with
the `jpeg` feature.

## Keep true

- Coordinates are unitless `f64`, right-handed and Z-up. Unit and axis conversion happens at import and
  export boundaries.
- An operation creates a new mesh for the changed part. Unchanged parts stay shared between snapshots.
- Booleans carry certificates tied to a geometry fingerprint. Code that changes a mesh must not leave an
  old certificate valid.
- When a boolean result depends on shifting the tool, strict mode rolls back with
  `SCULTA_BOOLEAN_APPROXIMATE`.
- Output is deterministic. The benchmarks compare fingerprints between runs.

## Tests

`crates/sculta-core/tests/`. Useful starting points: `boolean_seams.rs`, `csg_localized.rs`,
`boolean_nudge_policy.rs`, `fuzz_invariants.rs`, `fuzz_converter.rs`, `issue_regressions.rs`. For booleans,
also use `bench/csg_bench.py` and `bench/csg_parity.py`.
