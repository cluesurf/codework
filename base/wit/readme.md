# WebAssembly WIT

WebAssembly Interface Types (WIT) is the Component Model interface definition language for composable, shared-nothing WebAssembly components. It defines kebab-case packages, interfaces, worlds, records, enums, variants, `option<T>`, and `result<T, E>` types mapped onto the canonical ABI.

## Implementation notes

- `01-record-model` defines the `model` interface (`result-status`, `machine-metadata`, and `benchmark-result` with `u64` timings, `list<u64>`, and `option<string>`) in `code.wit` and imports it in a verification `world` in `test.wit`.
- `02-roundtrip-contract` declares `validation-error` variants and `validate`/`roundtrip` functions returning `result<benchmark-result, list<validation-issue>>` in `code.wit`, wired into a conformance runner world in `test.wit`.

## Trade-offs

- Algebraic `option`, `result`, and `variant` types eliminate raw linear-memory pointer shims across guest languages, while canonical ABI value lifting and lowering add marshaling cost on fine-grained calls.
