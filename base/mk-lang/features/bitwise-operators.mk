export Main(sys: &System): WriteError!void {
    mask_a: u8 = 0b1100
    mask_b: u8 = 0b1010
    band := mask_a & mask_b
    bor := mask_a | mask_b
    bxor := mask_a ^ mask_b
    bnot := (~mask_a) & 0b1111
    try sys.Print("{band} {bor} {bxor} {bnot}\n", (band, bor, bxor, bnot))
}
