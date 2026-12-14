%define api.pure full
%token <str> NAME
%nterm <str> greeting
%%
/* Build with: bison -L c greet.y, bison -L c++ greet.y, or bison -L java greet.y */
greeting : NAME { $$ = $1; } ;
%%
/* Host epilogue formats "Hello, " + name + "!" per target language */
