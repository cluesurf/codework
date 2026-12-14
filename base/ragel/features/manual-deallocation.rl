#include <stdlib.h>

int sumHeapFour(void) {
  int *nums = (int *)malloc(4 * sizeof(int));
  int cs = 0, sum = 0;
  nums[0] = 5; nums[1] = 10; nums[2] = 15; nums[3] = 20;
  const int *p = nums, *pe = nums + 4;
  %%{
    machine heap_sum;
    alphtype int;
    main := any+ ${ sum += fc; };
    write data;
    write init;
    write exec;
  }%%
  free(nums);
  nums = NULL;
  return sum;
}
