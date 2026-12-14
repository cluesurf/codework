#include <stdbool.h>

bool checkRadix(void) {
  int dec = 42, hex = 0x2A, oct = 052, bin = 0b101010;
  return dec == hex && hex == oct && oct == bin;
}

%%{
  machine radix_byte;
  alphtype unsigned char;
  answer = 42 | 0x2A;
  main := answer @{ matched = 1; };
  write data;
}%%
