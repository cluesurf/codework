/*@ lemma radix_equal:
  @   0b101010 == 052 && 052 == 0x2A && 0x2A == 42;
  @*/
/*@ assigns \nothing;
  @ ensures \result == 1;
  @*/
int check_radix(void) {
  int bin = 0b101010;
  int oct = 052;
  int hex = 0x2A;
  return bin == oct && oct == hex && hex == 42;
}
