%{
#include <stdio.h>
%}
%token NUMBER
%%
/* Yacc uses % for directives and $$/$1/$3 value sigils in actions */
total : NUMBER '+' NUMBER {
          int count = $1;
          int scores_len = $3;
          $$ = count + scores_len;
      }
      ;
%%
