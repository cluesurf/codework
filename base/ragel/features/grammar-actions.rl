#include <stddef.h>

int evalSum(const char *s, size_t n) {
  int cs = 0, lhs = 0, rhs = 0, total = 0;
  const char *p = s, *pe = s + n, *eof = pe;
  %%{
    machine SumGrammar;
    action lhs_d { lhs = lhs * 10 + (fc - '0'); }
    action rhs_d { rhs = rhs * 10 + (fc - '0'); }
    action top   { total = lhs + rhs; }
    main := ([0-9]+ $lhs_d) '+' ([0-9]+ $rhs_d) %top;
    write data;
    write init;
    write exec;
  }%%
  return total;
}
