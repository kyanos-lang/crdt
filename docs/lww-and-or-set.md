# LWW and OR-Set

## Goal

Merge last-writer-wins registers and observed-remove sets beside (or instead of)
RGA text.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| LWW | Timestamp / actor tie-break via `lww_set` / `lww_merge` |
| OR-Set | Add/remove tags; `or_set_apply_*` for peer ops |
| Independence | These types do not embed inside nested Automerge documents |

## LWW register

```kya
import crdt::lww_new;
import crdt::lww_set;
import crdt::lww_merge;
import crdt::lww_value;

let mut a = lww_new();
lww_set(&mut a, "v1", /* … */)?;
lww_merge(&mut a, &b)?;
let v = lww_value(&a);
```

Also: `lww_new_value` for an initial value.

## Observed-remove set

```kya
import crdt::or_set_new;
import crdt::or_set_add;
import crdt::or_set_remove;
import crdt::or_set_contains;
import crdt::or_set_values;
import crdt::or_set_apply_add;
import crdt::or_set_apply_remove;

let mut s = or_set_new();
or_set_add(&mut s, "member")?;
or_set_remove(&mut s, "member")?;
```

## Pitfalls

- Using OR-Set remove without applying the matching add tags on peers.
- Assuming LWW wall-clock order without understanding actor tie-breaks in this package.
- Nesting these into a single “document CRDT” API — compose them in application state.

## Related

- [RGA text](text-rga.md) · [Errors](errors.md)
