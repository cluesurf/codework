USING: kernel math prettyprint sequences ;
IN: first-class-functions

: add-one ( n -- n' ) 1 + ;
: square ( n -- n^2 ) dup * ;

: apply-all ( x quots -- result )
    [ call( a -- b ) ] each ;

3 { [ add-one ] [ square ] } apply-all .  ! 16
