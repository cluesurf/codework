int *run_bitwise() {
  int mask_a = 0x0c; // 0b1100
  int mask_b = 0x0a; // 0b1010
  return ({
    mask_a & mask_b,
    mask_a | mask_b,
    mask_a ^ mask_b,
    (~mask_a) & 0x0f
  });
}
