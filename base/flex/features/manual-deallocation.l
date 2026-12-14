%option noyywrap
%{
#include <stdio.h>
#include <stdlib.h>

int sumHeap(void) {
  int *nums = (int *)malloc(4 * sizeof(int));
  nums[0] = 5; nums[1] = 10; nums[2] = 15; nums[3] = 20;
  int total = nums[0] + nums[1] + nums[2] + nums[3];
  free(nums);
  nums = NULL;
  return total;
}
%}
%%
"sum"  { printf("%d\n", sumHeap()); }
.|\n   ;
%%
