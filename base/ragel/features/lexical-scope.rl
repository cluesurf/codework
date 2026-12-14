#include <stdio.h>

static const int base = 10;

int addBase(int x) {
  return x + base;
}

int callWithShadow(int x) {
  int base = 100;
  (void)base;
  return addBase(x);
}

%%{
  machine scope_demo;
  main := 'x' @{ printf("%d\n", callWithShadow(5)); };
  write data;
}%%
