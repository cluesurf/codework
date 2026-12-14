#include <stdio.h>

int addFast(int a, int b) {
  int cs = 0, result = 0;
  const char *p = "+", *pe = p + 1;
  %%{
    machine add_fast;
    action compute_sum {
      result = a + b;
    }
    main := '+' @compute_sum;
    write data;
    write init;
    write exec;
  }%%
  return result;
}
