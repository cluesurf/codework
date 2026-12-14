#include <stdbool.h>

int sumMiddle(int *data, bool *sameAddr) {
  int cs = 0, sum = 0;
  const int *middle = data + 1;
  const int *p = middle, *pe = data + 4;
  *sameAddr = (&middle[0] == &data[1]);
  %%{
    machine slice_sum;
    alphtype int;
    main := any+ ${ sum += fc; };
    write data;
    write init;
    write exec;
  }%%
  return sum;
}
