USING: kernel math prettyprint ;
IN: compiler-macros

! Marking `square` foldable folds constant literal calls at compile time
: square ( x -- y ) dup * ; foldable

: const-square ( -- n )
    6 square ;

: runtime-square ( n -- y )
    square ;

const-square .      ! 36 (folded at compile time)
5 runtime-square .  ! 25 (computed at runtime)
