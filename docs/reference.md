# Reference cheat sheet

## Package

| Field | Value |
| :--- | :--- |
| Import name | `crdt` |
| Source | [github.com/kyanos-lang/crdt](https://github.com/kyanos-lang/crdt) |
| Version | **0.1.1** |
| Status | **Preview** |
| Toolchain | **Kyanos 1.0.105** |
| Entry | `src/lib.kya` |

## Public exports

| Area | Symbols |
| :--- | :--- |
| Identity | `ActorId`, `OpId`, `actor_id`, `op_id`, `op_id_*`, `root_op_id`, `is_root` |
| Text | `Text`, `RgaNode`, `text_new`, `text_insert`, `text_delete`, `text_apply`, `text_value`, `text_len`, `text_from_snapshot`, `node_new` |
| Ops | `TextOp`, `OP_INSERT`, `OP_DELETE`, `text_op_*` |
| LWW | `LwwRegister`, `lww_new`, `lww_new_value`, `lww_set`, `lww_merge`, `lww_value` |
| OR-Set | `OrSet`, `or_set_new`, `or_set_add`, `or_set_remove`, `or_set_apply_*`, `or_set_contains`, `or_set_values` |
| Codec | `encode_op`, `decode_op`, `encode_snapshot`, `decode_snapshot` |
| Errors | `CrdtError`, `describe`, `err_*`, `ERR_*` |

## Smoke / recipe

| Path | Role |
| :--- | :--- |
| `scripts/build_smoke.sh` | Offline convergence / codec / LWW / OR-Set |
| `examples/collab_text/` | Rooms recipe (Preview) |
| `tests/convergence`, `tests/restart`, `tests/codec` | Property / restart / codec dogfood |

## Related docs in this tree

[Index](index.md) · [Overview](overview.md) · [Getting started](getting-started.md) ·
[RGA text](text-rga.md) · [LWW and OR-Set](lww-and-or-set.md) ·
[Codec and snapshots](codec-and-snapshots.md) · [Errors](errors.md) ·
[Limits](limits-and-gold.md)
