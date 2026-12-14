USING: arrays math namespaces prettyprint sequences ;
IN: dynamic-typing

SYMBOL: slot

: dynamic-sequence ( -- pair )
    [
        10 slot set
        slot get 5 +
        "ten" slot set
        slot get length
        2array
    ] with-scope ;

dynamic-sequence .  ! { 15 3 }
