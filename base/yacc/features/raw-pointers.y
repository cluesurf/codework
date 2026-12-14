%token NUMBER
%%
mutate_ptr : NUMBER {
               int count = $1;
               int *ptr = &count;
               *ptr = 25;
               $$ = count;
           }
           ;
%%
