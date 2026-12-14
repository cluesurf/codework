USING: kernel math prettyprint ;
IN: stack-effect-signatures

: add-one ( n -- n' )
    1 + ;

: apply-twice ( x quot: ( x -- x ) -- x )
    dup [ call ] dip call ; inline

! A mismatched signature like `: bad ( x -- y ) dup ;` fails to compile
! with a stack-effect-mismatch error because it leaves 2 items, not 1.

3 [ add-one ] apply-twice .  ! 5
