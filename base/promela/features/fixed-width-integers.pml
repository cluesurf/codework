init {
  byte small = 127;            // 8-bit unsigned (1 byte)
  unsigned port : 16 = 65535;  // 16-bit unsigned (2 bytes)
  int counter32 = 1000000;     // 32-bit signed (4 bytes)
  int width64 = 0;
  c_code {
    long long counter64 = 1000000000000LL;
    Pinit->width64 = (int)sizeof(counter64);
  };
  assert(small == 127 && port == 65535 && counter32 == 1000000 && width64 == 8);
}
