#include <stdio.h>

const char *classifyScore(int score) {
  int cs = 0; const char *label = "retry";
  const int *p = &score, *pe = p + 1;
  %%{
    machine score_match;
    alphtype int;
    main := 100 @{ label = "perfect"; }
          | 80..99 @{ label = "strong"; }
          | 60..79 @{ label = "passing"; }
          | 0..59 @{ label = "retry"; };
    write data;
    write init;
    write exec;
  }%%
  return label;
}
