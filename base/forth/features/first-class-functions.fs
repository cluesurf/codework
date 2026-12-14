: add-one ( n -- n' ) 1+ ;
: square ( n -- n^2 ) dup * ;

\ Store execution tokens (xt) in a cell array and apply each in sequence
create operations ' add-one , ' square ,

: apply-all ( x table count -- x' )
  cells over + swap ?do
    i @ execute
  1 cells +loop ;

3 operations 2 apply-all . cr \ 16
