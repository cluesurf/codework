fn scan_header(header: &[u8; 8], limit: usize) -> u16 {
    let bounded = if limit < header.len() { limit } else { header.len() };
    let mut checksum: u16 = 0;
    let mut index = 0;
    while index < bounded {
        checksum += header[index] as u16;
        index += 1;
    }
    checksum
}

// Kani proves termination and bounds safety within 8 iterations; an unbounded
// `while x != 0` loop violates the unwinding assertion and is rejected.
#[kani::proof]
#[kani::unwind(9)]
fn verify_bounded_packet_scan() {
    let header: [u8; 8] = kani::any();
    let limit: usize = kani::any();
    let checksum = scan_header(&header, limit);
    assert!(checksum <= 8 * (u8::MAX as u16));
}
