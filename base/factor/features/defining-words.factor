USING: kernel math parser prettyprint words ;
IN: defining-words

! Defining word creating a new dictionary entry with a baked-in offset
SYNTAX: ADDER:
    CREATE-WORD scan-object
    [ + ] curry ( n -- sum ) define-declared ;

ADDER: plus5 5

10 plus5 .  ! 15
2 plus5 .   ! 7
