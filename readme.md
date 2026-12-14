# crdt

**Preview** collaborative CRDTs for Kyanos: operation-based **RGA text**, **LWW
register**, and **observed-remove set**. Framework-free merge core — not an
`app` builtin. Applications own actor auth, VyraDB persistence, KyanosQ
transport, and `app::room_*` fan-out.

| | |
|---|---|
| Package | **`crdt` 0.1.0** (Preview) |
| Requires Kyanos | **1.0.105** |
| Docs | [docs/index.md](docs/index.md) |

## Documentation

British-English field notes: [docs/index.md](docs/index.md) — RGA text, LWW /
OR-Set, codec/snapshots, errors, and Gold gate honesty.

## Usage

```toml
[dependencies.crdt]
path = "../../../kpkgs/crdt"
```

```kya
let actor = crdt::actor_id("alice")?;
let mut doc = crdt::text_new(actor);
let ops = crdt::text_insert(&mut doc, 0, "Hi")?;
crdt::text_apply(&mut peer, ops.get(0))?;
let s = crdt::text_value(&doc);
let wire = crdt::encode_op(ops.get(0));
let snap = crdt::encode_snapshot(&doc);
```

Unicode scalar indices (not UTF-8 byte offsets). Deletes are tombstones (no GC in v1).

## Build and smoke

```bash
export KYANOS_LIB=/path/to/kyanos/lib
./scripts/build_smoke.sh
```

Recipe: [`examples/collab_text/`](examples/collab_text/). Catalogue: [Packages](https://kyanoslang.org/packages).
