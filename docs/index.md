# crdt — collaborative CRDTs for Kyanos

Package source of truth for integrating **`crdt`** (**0.1.0**, **Preview**):
operation-based **RGA text**, **LWW register**, and **observed-remove set**.

Aimed at Kyanos **developers**, **programmers**, and **architects** building
local-first / multi-actor collaboration outside the `app` framework core.

Framework-free merge core — **not** an `app` builtin. Applications own actor
auth, VyraDB persistence, KyanosQ transport, and `app::room_*` fan-out.
Requires toolchain **Kyanos 1.0.105**. Every fallible call returns
`Result<T, CrdtError>`.

## What you will be able to do

- Create an RGA text document, insert/delete by Unicode scalar index, and apply peer ops.
- Merge LWW registers and OR-Sets across actors.
- Encode/decode ops and NDJSON snapshots for restart / wire transport.
- Know Preview limits and the Gold promotion gate.

## Contents

- [Overview and boundaries](overview.md)
- [Getting started](getting-started.md)
- [RGA text](text-rga.md)
- [LWW and OR-Set](lww-and-or-set.md)
- [Codec and snapshots](codec-and-snapshots.md)
- [Errors](errors.md)
- [Limits and Gold gate](limits-and-gold.md)
- [Reference cheat sheet](reference.md)

## Related reading

| Need | Go here |
| :--- | :--- |
| Package stub / pins | [../readme.md](../readme.md) |
| Rooms recipe | [../examples/collab_text/](../examples/collab_text/) |
| App streaming / rooms | Toolchain app streaming docs |
| Sector matrix | Systems sector-capability matrix (Preview row) |
| Registry catalogue | [Packages](https://kyanoslang.org/packages) |
