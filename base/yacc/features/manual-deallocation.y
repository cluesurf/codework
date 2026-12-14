%{
#include <stdlib.h>
%}
%token RUN
%%
sum_heap : RUN {
             int *nums = (int *)malloc(4 * sizeof(int));
             nums[0] = 5; nums[1] = 10; nums[2] = 15; nums[3] = 20;
             $$ = nums[0] + nums[1] + nums[2] + nums[3];
             free(nums);
             nums = NULL;
         }
         ;
%%
