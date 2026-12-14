USING: kernel math prettyprint sequences ;
IN: immediate-words

! Parsing word executes at compile time on the definition accumulator
SYNTAX: DOUBLE-LIT
    dup pop 2 * suffix! ;

: answer ( -- n )
    21 DOUBLE-LIT ;

answer .  ! 42
