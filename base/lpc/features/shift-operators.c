int *run_shifts() {
  int left = 3 << 2;
  int arith = -16 >> 2;
  int logical = (-16 & 0xffffffff) >> 2;
  return ({ left, arith, logical });
}
