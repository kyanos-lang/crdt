# Errors

## Goal

Interpret `CrdtError` from argument, index, codec, and causal failures.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Shape | `CrdtError { code, message }` |
| Describe | `describe(&e)` → `crdt:<kind>` |
| Result | Fallible APIs return `Result<T, CrdtError>` |

## Codes

| `code` | Constant | Meaning |
| ---: | :--- | :--- |
| 1 | `ERR_ARG` | Invalid argument from the caller |
| 2 | `ERR_CODEC` | Malformed op / snapshot codec payload |
| 3 | `ERR_INDEX` | Index out of visible Unicode-scalar range |
| 4 | `ERR_CAUSAL` | Unknown predecessor / missing causal dependency |

Helpers: `err_arg`, `err_codec`, `err_index`, `err_causal`, `crdt_error`.

## Pitfalls

- Dropping ops on `ERR_CAUSAL` instead of buffering until the predecessor arrives.
- Using byte offsets → frequent `ERR_INDEX` on multi-byte Unicode.
- Matching only on `message` text — prefer `code`.

## Related

- [Getting started](getting-started.md) · [RGA text](text-rga.md)
