USING: kernel math prettyprint ;
IN: quotations-as-programs

: linear-step ( -- quot: ( x -- y ) )
    [ 2 * 1 + ] ;

6 [ 2 * 1 + ] call .            ! 13
0 linear-step call( x -- y ) .  ! 1
