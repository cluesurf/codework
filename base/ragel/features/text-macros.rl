#include <stdio.h>

#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

%%{
  machine macro_eval;
  action show {
    printf("%d %d\n", MAX_VALUE(10, 25), MAX_VALUE(3 + 4, 6));
  }
  main := 'm' @show;
  write data;
}%%
