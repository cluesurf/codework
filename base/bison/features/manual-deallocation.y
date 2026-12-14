%code {
#include <stdlib.h>
}
%union { int *arr; int sum; }
%token RUN
%nterm <sum> total
%destructor { free($$); } <arr>
%%
total : RUN {
    int *p = (int *)malloc(4 * sizeof(int));
    p[0] = 5; p[1] = 10; p[2] = 15; p[3] = 20;
    $$ = p[0] + p[1] + p[2] + p[3];
    free(p); p = NULL;
} ;
%%
