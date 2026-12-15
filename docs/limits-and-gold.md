# Limits (Preview)

## Goal

Stay honest about Preview limits and what must land before claiming production readiness.

## Current limits

| Limit | Honesty |
| :--- | :--- |
| Status | **Preview** |
| Tombstones | Grow forever in v1 (no compaction) |
| Transport | Keep op/snapshot payloads within your bus or HTTP budget (often ~1 MiB) |
| Auth / ACL | Application-owned |
| Recipe | `examples/collab_text` is single-process rooms + optional file snapshot |

## Before production use

1. Convergence property tests green  
2. Snapshot + op replay restart green  
3. Two-process concurrent edit + reconnect recipe  
4. Documented limits (payload size, tombstone growth, app-owned auth)  

## Related

- [Overview](overview.md) · [Codec and snapshots](codec-and-snapshots.md) · Example [collab_text](../examples/collab_text/)
