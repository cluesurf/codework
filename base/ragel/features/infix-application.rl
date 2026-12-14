#include <stdbool.h>

static bool divides(int a, int b) { return b % a == 0; }

%%{
  machine infix_ops;
  even_digit = [0-9] - ('1' | '3' | '5' | '7' | '9');
  div_check = '3' ',' "12" @{ ok = divides(3, 12); };
  main := (even_digit | div_check);
  write data;
}%%
