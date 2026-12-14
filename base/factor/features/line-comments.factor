USING: math prettyprint ;
IN: line-comments

! Double an integer by multiplying it by two
: double-value ( n -- doubled )
    2 * ; ! Multiply top of stack by 2 and return the product

6 double-value .   ! 12
-3 double-value .  ! -6
