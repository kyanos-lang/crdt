# RGA text

## Goal

Maintain a convergent plain-text document with operation-based RGA inserts and
tombstone deletes.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Actor | Every document is created with an `ActorId` (`actor_id`) |
| Index | Positions are Unicode **scalar** indices |
| Apply | `text_apply` integrates a peer `TextOp` (causal buffer on missing preds) |
| Value | `text_value` / `text_len` skip tombstones for the visible string |

## How to

```kya
import crdt::actor_id;
import crdt::text_new;
import crdt::text_insert;
import crdt::text_delete;
import crdt::text_apply;
import crdt::text_value;
import crdt::text_len;

let actor = actor_id("alice")?;
let mut doc = text_new(actor);
let ops = text_insert(&mut doc, 0, "Hello")?;
text_delete(&mut doc, 0, 1)?;   // tombstone first scalar
text_apply(&mut peer, ops.get(0))?;
let s = text_value(&doc);
let n = text_len(&doc);
```

| API | Role |
| :--- | :--- |
| `text_new` / `text_from_snapshot` | Create / restore |
| `text_insert` / `text_delete` | Local mutations → ops |
| `text_apply` | Integrate a peer op |
| `text_value` / `text_len` | Visible content |
| `TextOp` / `text_op_insert` / `text_op_delete` | Op constructors |
| `OpId` / `op_id_*` / `root_op_id` | Causal identity |

## Pitfalls

- Deleting by byte offset into UTF-8 multi-byte characters.
- Dropping ops when `ERR_CAUSAL` fires without buffering for later apply.
- Expecting tombstone GC — not in v1 (document growth is a product concern).

## Related

- [Codec and snapshots](codec-and-snapshots.md) · [LWW and OR-Set](lww-and-or-set.md)
