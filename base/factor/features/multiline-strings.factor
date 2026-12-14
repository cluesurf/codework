USING: prettyprint sequences splitting ;
IN: multiline-strings

: address-block ( -- str )
    "Line 1
Line 2" ;

address-block split-lines length .  ! 2
