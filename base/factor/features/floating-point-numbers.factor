USING: kernel math math.constants prettyprint ;
IN: floating-point-numbers

: circle-area ( radius -- area )
    sq pi * ;

2.5 circle-area .    ! 19.634954084936208
1.0 0.0 / .          ! 1/0. (+Infinity)
0.0 0.0 / fp-nan? .  ! t
0.0 0.0 / dup = .    ! f (NaN is not equal to itself)
