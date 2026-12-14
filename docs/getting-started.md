# Getting started

## Goal

Depend on the package, edit a text document, and run smoke.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Pin | Package **0.1.0** expects toolchain **Kyanos 1.0.105** |
| Import | `mod crdt;` |
| Smoke | `./scripts/build_smoke.sh` (needs `KYANOS_LIB`) |

## Dependency

```toml
[dependencies.crdt]
path = "../../../kpkgs/crdt"
# or SDK: share/pkgs/crdt/<ver>/ when vendored
```

## First edits

```kya
mod crdt;

fn main() {
    let actor = crdt::actor_id("alice")?;
    let mut doc = crdt::text_new(actor);
    let ops = crdt::text_insert(&mut doc, 0, "Hi")?;
    // peer:
    // crdt::text_apply(&mut peer, ops.get(0))?;
    let s = crdt::text_value(&doc);
    let wire = crdt::encode_op(ops.get(0));
    let snap = crdt::encode_snapshot(&doc);
}
```

## Build and smoke

```bash
export KYANOS_LIB=/path/to/kyanos/lib
./scripts/build_smoke.sh
```

Offline smoke covers insert/delete, concurrent convergence, op permutation
(causal buffer), codec round-trip, LWW, OR-Set, and multi-byte Unicode.

## Recipe

See [`examples/collab_text/`](../examples/collab_text/) for rooms + optional
VyraDB / KyanosQ bridge. Auth and durable roster remain application concerns.

## Pitfalls

- Using UTF-8 byte offsets instead of Unicode scalar indices.
- Expecting `app` to open a CRDT for you — path-dep and wire it yourself.
- Claiming Gold before the matrix gate is green (see [Limits and Gold](limits-and-gold.md)).

## Related

- [RGA text](text-rga.md) · [Codec and snapshots](codec-and-snapshots.md) · [Errors](errors.md)
