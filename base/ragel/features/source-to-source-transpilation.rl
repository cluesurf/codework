/* Transpiled to readable C source via `ragel -C greet.rl -o greet.c` */
#include <stdio.h>
#include <string.h>

void greet(const char *name) {
  int cs = 0;
  const char *p = name, *pe = name + strlen(name), *eof = pe;
  %%{
    machine greet;
    main := [A-Za-z]+ %{ printf("Hello, %s!\n", name); };
    write data;
    write init;
    write exec;
  }%%
}
