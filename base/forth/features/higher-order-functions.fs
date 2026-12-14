\ Accept an execution token (xt) and invoke it twice on the input value
: apply-twice ( x xt -- x' )
  dup >r execute r> execute ;

: add-three ( n -- n' ) 3 + ;
: double ( n -- n' ) 2 * ;

4 ' add-three apply-twice . cr \ 10
3 ' double apply-twice . cr    \ 12
