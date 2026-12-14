// WGSL provides zero filesystem, clock, or environment I/O primitives.
fn normalizeAscii(code: u32) -> u32 {
    if (code >= 65u && code <= 90u) {
        return code + 32u;
    }
    return code;
}
