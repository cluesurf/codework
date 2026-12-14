USING: kernel math prettyprint ;
IN: function-composition

: increment ( x -- y ) 1 + ;
: square ( x -- y ) dup * ;

: increment-then-square ( -- quot: ( x -- y ) )
    [ increment ] [ square ] compose ;

4 increment-then-square call( x -- y ) .  ! 25
