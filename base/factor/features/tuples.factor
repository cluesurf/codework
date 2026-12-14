USING: prettyprint sequences ;
IN: tuples

: make-pair ( -- pair )
    { "Ada" 1843 } ;

make-pair first .   ! "Ada"
make-pair second .  ! 1843
