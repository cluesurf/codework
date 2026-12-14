# Schema

Schema is a data definition language (`.schema`) built for game networking, save files, and cooked binary assets. From one package of constants, dense enums, bit flags, bit-bounded records, conditional fields, unions, and tables, the Go-based `schema` compiler generates deterministic bit-packed binary serialization code across 18 target languages.

## Implementation notes

- Upstream public repository: [mas-bandwidth/schema](https://github.com/mas-bandwidth/schema).
- Following Schema's aspect-oriented package layout, `code.schema` defines `const MaxHealth`, `enum ShipType`, `flags ShipFlags`, and `type Vec3`, while `test.schema` defines `type ShipState` in the same `package example` so `schema check` validates the directory cleanly.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Bit-level range packing, conditional fields, and zero-bit degenerate enums produce substantially tighter wire payloads than byte-aligned formats like Protocol Buffers or FlatBuffers.
- Teams must run a code-generation step for each target language, and the compiler itself is licensed under AGPL-3.0 with an explicit additional permission making generated code free to use under any license.
