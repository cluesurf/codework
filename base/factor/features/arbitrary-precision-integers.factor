USING: math.functions math.ranges prettyprint sequences ;
IN: arbitrary-precision-integers

: factorial ( n -- n! )
    [1..b] product ;

2 100 ^ .       ! 1267650600228229401496703205376
30 factorial .  ! 265252859812191058636308480000000
