// Constrained Noir functions accept only statically bounded loops so ACIR
// circuit size and termination are proven before proving begins.
// An unbounded `while x != 0 {}` loop is rejected outside `unconstrained fn`.
fn inspect_header(header: [u8; 8]) -> u32 {
    let mut checksum: u32 = 0;
    for i in 0..8 {
        checksum += header[i] as u32;
    }
    checksum
}

#[test]
fn test_verified_bounded_execution() {
    let packet: [u8; 8] = [1, 2, 3, 4, 5, 6, 7, 8];
    assert_eq(inspect_header(packet), 36);
}
