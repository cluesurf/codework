#include <stdbool.h>
#include <string.h>

bool isSemver(const char *s) {
  int cs = 0; bool ok = false;
  const char *p = s, *pe = s + strlen(s), *eof = pe;
  %%{
    machine semver;
    version = /[0-9]+\.[0-9]+\.[0-9]+/;
    main := version %{ ok = true; };
    write data;
    write init;
    write exec;
  }%%
  return ok;
}
