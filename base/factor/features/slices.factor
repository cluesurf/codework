USING: prettyprint sequences ;
IN: slices

: sum-middle-slice ( -- total )
    1 4 { 10 20 30 40 50 } <slice> sum ;

sum-middle-slice .  ! 90
