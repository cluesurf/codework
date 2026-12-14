#include <stdio.h>

// Multiplies input integer n by 2
int doubleValue(int n) {
  return 2 * n; // double the value
}

%%{
  # Full-line Ragel comment above machine definition
  machine doubler;
  action run { printf("%d\n", doubleValue(fc - '0')); } # emit doubled digit
  main := [0-9] @run;
  write data;
}%%
