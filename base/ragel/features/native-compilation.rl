/* Compiled to native binary via: ragel -C hello.rl -o hello.c && cc hello.c -o hello */
#include <stdio.h>

int main(void) {
  int cs = 0;
  const char *p = "Ada", *pe = p + 3;
  %%{
    machine hello;
    main := "Ada" @{ printf("Hello, Ada!\n"); };
    write data;
    write init;
    write exec;
  }%%
  return 0;
}
