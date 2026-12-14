USING: continuations kernel math math.parser prettyprint ;
IN: exceptions

ERROR: non-positive-error value ;

: parse-positive ( text -- n )
    string>number dup [ 0 > ] [ f ] if*
    [ non-positive-error ] unless ;

: safe-positive ( text -- n )
    [ parse-positive ] [ 2drop 0 ] recover ;

"12" safe-positive .  ! 12
"-4" safe-positive .  ! 0
