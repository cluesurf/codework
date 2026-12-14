$version: "2.0"

namespace example.health

// Built-in smithy.api#Unit represents the single-inhabitant empty value
operation RecordPing {
    input: Unit
    output: Unit
}
