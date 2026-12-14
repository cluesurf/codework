int binVal = 0;

init {
  int octVal = 052;
  int hexVal = 0x2A;
  c_code { now.binVal = 0b101010; };
  assert(binVal == 42 && octVal == 42 && hexVal == 42)
}
