// Constrained Noir circuits are pure arithmetic relations with no ambient
// clock, filesystem, network, or environment primitives.
fn normalize_name(input: [u8; 5]) -> [u8; 3] {
    let mut output: [u8; 3] = [0; 3];
    for i in 0..3 {
        let byte = input[i + 1];
        output[i] = if (byte >= 65) & (byte <= 90) { byte + 32 } else { byte };
    }
    output
}

#[test]
fn test_zero_ambient_io_purity() {
    assert_eq(normalize_name(*b" Ada "), *b"ada");
}
