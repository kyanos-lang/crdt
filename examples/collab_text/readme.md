# collab_text example

Preview recipe: `crdt` RGA text + process-local `app::room_*`.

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

## Status

This example stays **Preview**: single-process rooms and an optional file
snapshot. Multi-process concurrent edit, reconnect, durable op-log, and a peer
bridge are application-owned follow-ons — not claimed here.

## Limits

- Keep wire payloads within your transport budget
- Tombstones grow (no GC in v1)
- Auth / ACL is application-owned
