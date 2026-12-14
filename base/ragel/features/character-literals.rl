#include <stdint.h>

%%{
  machine char_scalars;
  alphtype unsigned int;
  letter = 'A';
  omega = 0x03A9;
  main := letter @{ code_a = fc; } omega @{ code_omega = fc; };
  write data;
}%%
