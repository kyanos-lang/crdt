# Overview and boundaries

## Goal

Use a small, framework-free CRDT merge core for collaborative text and simple
sets/registers — without bundling sync into `app` Boot Day-1.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Status | **Preview** (Taskour **CRDT**); collaborative text is in v1 |
| Ownership | Apps own auth, roster, VyraDB, KyanosQ, room fan-out |
| Errors | `Result<T, CrdtError>` on fallible calls |
| Indices | Unicode **scalar** indices — not UTF-8 byte offsets |
| Deletes | Tombstones; **no GC** in v1 |

## Topology

```text
Peer A (actor)          Peer B (actor)
   text_insert/delete      text_apply(ops)
        |                      ^
        +---- encode_op -------+
        |
   optional: rooms_bus / KyanosQ / VyraDB  (app-owned)
```

## When to use

- Multi-actor collaborative plain text with causal op apply.
- LWW fields or OR-Set membership beside the text document.
- Snapshot + op replay for process restart experiments.

## Non-goals

- Bundling into `app` / Boot Day-1
- Tombstone compaction / offline P2P without a server
- Automerge-style nested documents or WOOT
- Durable roster product or Pulse live editor UI

## Related

- [Getting started](getting-started.md) · [RGA text](text-rga.md) · [Limits and Gold gate](limits-and-gold.md)
