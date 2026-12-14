/*@ assigns \nothing;
  @ ensures \result == 8;
  @*/
unsigned bitwise_demo(void) {
  unsigned mask_a = 0b1100U;
  unsigned mask_b = 0b1010U;
  unsigned r_and = mask_a & mask_b;
  unsigned r_or  = mask_a | mask_b;
  unsigned r_xor = mask_a ^ mask_b;
  unsigned r_not = (~mask_a) & 0xFU;
  //@ assert r_and == 8 && r_or == 14 && r_xor == 6 && r_not == 3;
  return r_and;
}
