USING: kernel math prettyprint ;
IN: postfix-application

! Operands always precede each operator in postfix order
: compute-scaled ( a b factor -- result )
    [ + ] dip * ;

3 4 + 5 * .             ! 35
3 4 5 compute-scaled .  ! 35
2 6 3 compute-scaled .  ! 24
