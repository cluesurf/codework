%{
#include <stdio.h>
%}
%%
hello: { printf("Hello, World!\n"); }
%%
int main() { return 0; }
