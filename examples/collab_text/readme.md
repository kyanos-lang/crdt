# collab_text example

Preview stranger-facing recipe: `kpkgs/crdt` RGA text + process-local `app::room_*`.

## Run

```bash
export KYANOS_LIB=/path/to/kyanos/lib
cd examples/collab_text
kyanos build --manifest-path kyanos.toml -o ../../target/collab_text
./../../target/collab_text
```

Optional snapshot file:

```bash
export CRDT_SNAPSHOT=/tmp/collab.snap
```

## Endpoints

| Method | Path | Role |
|--------|------|------|
| GET | `/` | HTML hint |
| GET | `/events?room=doc&member=NAME` | SSE join |
| GET | `/doc` | Current text |
| POST | `/edit` | Form `text` appends; `remote_op` applies peer JSON |

## Gold gate (not claimed yet)

Two-process concurrent edit + reconnect + VyraDB op-log + KyanosQ peer bridge must be green before matrix **Gold**. This example stays **Preview**: single-process rooms, optional file snapshot, documented peer bridge.

## Limits

- Q-Wire payload ~1 MiB when you add `kyanosq_client`
- Tombstones grow (no GC in v1)
- Auth / ACL is application-owned
