\ Forth words return multiple results directly on the data stack
: divmod ( dividend divisor -- quotient remainder )
  /mod swap ;

17 5 divmod
swap ." quotient=" . ." remainder=" . cr \ quotient=3 remainder=2
