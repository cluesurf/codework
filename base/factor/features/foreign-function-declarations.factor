USING: alien.c-types alien.syntax prettyprint ;
IN: foreign-function-declarations

! Bind libc's C `abs(int)` under the Factor word `c-abs`
FUNCTION-ALIAS: c-abs int abs ( int value )

-42 c-abs .  ! 42
17 c-abs .   ! 17
