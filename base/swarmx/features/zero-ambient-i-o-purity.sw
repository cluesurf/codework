module normalize

// With no `uses [...]` capability parameter, SwarmX provides zero primitives
// to access the clock, filesystem, network, or environment variables.
pub def normalize_name(s: string) -> string {
    return s.trim()
}

test "pure normalization is deterministic" {
    assert normalize_name(" Ada ") == "Ada"
}
