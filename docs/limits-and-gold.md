# Limits and Gold gate

## Goal

Stay honest about Preview limits and what must land before a Gold matrix claim.

## Current limits

| Limit | Honesty |
| :--- | :--- |
| Status | **Preview** — not Gold |
| Tombstones | Grow forever in v1 (no compaction) |
| Transport | Q-Wire payload ~**1 MiB** when bridging via `kyanosq_client` |
| Auth / ACL | Application-owned |
| Recipe | `examples/collab_text` is single-process rooms + optional file snapshot |

## Gold promotion gate

1. Convergence property tests green  
2. Snapshot + op replay restart green  
3. Two-process concurrent edit + reconnect recipe  
4. Documented limits (Q-Wire 1 MiB, tombstone growth, app-owned auth)  
5. Matrix row promoted Preview → Gold  

Do not claim Gold in product copy until the sector-capability matrix row moves.

## Related

- [Overview](overview.md) · [Codec and snapshots](codec-and-snapshots.md) · Example [collab_text](../examples/collab_text/)
