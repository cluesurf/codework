#include <stdio.h>

int clamp(int value, int low, int high) {
  if (value < low) {
    return low;
  } else if (value > high) {
    return high;
  } else {
    return value;
  }
}

%%{
  machine clamp_stream;
  action emit { printf("%d\n", clamp(fc, 0, 10)); }
  main := any @emit;
  write data;
}%%
