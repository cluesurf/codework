c_decl {
  #include <stdint.h>
}

byte sz1; byte sz2; byte sz8;

init {
  c_code {
    int8_t small = 127;
    uint16_t port = 65535;
    int64_t counter = 1000000000000LL;
    now.sz1 = sizeof(small);
    now.sz2 = sizeof(port);
    now.sz8 = sizeof(counter);
  };
  assert(sz1 == 1 && sz2 == 2 && sz8 == 8)
}
