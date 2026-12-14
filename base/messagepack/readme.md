# MessagePack

MessagePack is a schemaless binary serialization format mapping directly onto the JSON data model plus raw binary byte arrays and typed extension frames. Compact single-byte tags encode small integers, short strings, maps, and arrays without field names being dropped from the wire.

## Implementation notes

- To keep diffs and source views UTF-8 readable, `.msgpack` benchmark files store annotated canonical hexadecimal wire layouts per the MessagePack specification.
- `01-record-model` encodes the canonical `BenchmarkResult` map (`fixmap`, `fixstr`, `uint16`/`uint32`, `fixarray`, `nil`) in `code.msgpack` and pairs it with byte-length checks and a failure-status frame in `test.msgpack`.
- `02-roundtrip-contract` defines canonical wire-type rules (shortest integer width, strict UTF-8 strings, no duplicate map keys) in `code.msgpack` and valid plus malformed hex frames in `test.msgpack`.

## Trade-offs

- Payloads stay significantly smaller and faster to parse than text JSON with zero schema boilerplate, but repeating string field keys on every message remains larger on the wire than schema-compiled formats such as Protobuf or Avro.
