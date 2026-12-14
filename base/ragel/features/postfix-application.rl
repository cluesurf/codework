#include <stdio.h>

int computeScaled(const char *s, size_t n) {
  int cs = 0, stack[8], top = 0, num = 0;
  const char *p = s, *pe = s + n, *eof = pe;
  %%{
    machine rpn;
    action digit { num = num * 10 + (fc - '0'); }
    action push  { stack[top++] = num; num = 0; }
    action add   { stack[top - 2] += stack[top - 1]; top--; }
    action mul   { stack[top - 2] *= stack[top - 1]; top--; }
    main := (([0-9]+ $digit %push | '+' @add | '*' @mul) ' '*)+;
    write data;
    write init;
    write exec;
  }%%
  return top > 0 ? stack[0] : 0;
}
