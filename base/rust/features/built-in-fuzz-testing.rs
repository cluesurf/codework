// Run 100 coverage-guided fuzz iterations: cargo fuzz run fuzz_parse_port -- -runs=100
#![no_main]
use libfuzzer_sys::fuzz_target;

fn parse_port(data: &[u8]) -> Option<u16> {
    std::str::from_utf8(data).ok()?.parse::<u16>().ok()
}

fuzz_target!(|data: &[u8]| {
    let _ = parse_port(data);
});
