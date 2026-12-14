#include <stdio.h>

int matchGreeting(const char *p, const char *pe) {
  int cs = 0, matched = 0;
  %%{
    machine greeting_match;
    greeting = "Hello, \"world\"\n";
    main := greeting @{ matched = 1; };
    write data;
    write init;
    write exec;
  }%%
  return matched;
}
