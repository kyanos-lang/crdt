# Codec and snapshots

## Goal

Serialise ops and document snapshots for wire transport and restart replay.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Op wire | `encode_op` / `decode_op` |
| Snapshot | NDJSON: meta JSON line, then one `encode_op` line per node insert (plus a delete line when tombstoned) |
| Rebuild | `decode_snapshot` rebuilds via `text_apply` |
| Alt restore | `text_from_snapshot` when reconstructing a `Text` |

## How to

```kya
import crdt::encode_op;
import crdt::decode_op;
import crdt::encode_snapshot;
import crdt::decode_snapshot;

let wire = encode_op(ops.get(0));
let op = decode_op(wire.as_str())?;
let snap = encode_snapshot(&doc);
let restored = decode_snapshot(snap.as_str())?;
```

## Pitfalls

- Hand-editing NDJSON snapshots without preserving causal order.
- Shipping snapshots larger than your transport budget (see Q-Wire ~1 MiB limit when using KyanosQ).
- Treating codec success as authentication — auth is application-owned.

## Related

- [RGA text](text-rga.md) · [Limits and Gold gate](limits-and-gold.md) · [Errors](errors.md)
