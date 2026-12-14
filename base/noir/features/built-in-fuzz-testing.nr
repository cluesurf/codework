// Run coverage-guided fuzzing natively: nargo fuzz
fn parse_port(bytes: [u8; 2]) -> Option<u16> {
    let port: u16 = ((bytes[0] as u16) << 8) | (bytes[1] as u16);
    if port == 0 {
        Option::none()
    } else {
        Option::some(port)
    }
}

#[fuzz]
fn fuzz_parse_port(data: [u8; 2]) {
    let parsed = parse_port(data);
    if parsed.is_some() {
        assert(parsed.unwrap() > 0);
    }
}
