module diagnostics

// Compiling with `swarmx check --json` reports a fixed cataloged code:
// {"code": "E301", "message": "type mismatch: expected int, found string"}
pub def broken() -> int {
    let count: int = "abc"
    return count
}
