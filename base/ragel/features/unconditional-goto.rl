#include <stdio.h>

int process(int ok1, int ok2) {
  int cs = 0, cleaned = 0;
  const char *p = "ab", *pe = p + 2;
  %%{
    machine step_flow;
    cleanup: any @{ cleaned = 1; };
    main := 'a' @{ if (!ok1) fgoto cleanup; }
            'b' @{ if (!ok2) fgoto cleanup; };
    write data;
    write init;
    write exec;
  }%%
  if (!cleaned) cleaned = 1;
  return cleaned;
}
