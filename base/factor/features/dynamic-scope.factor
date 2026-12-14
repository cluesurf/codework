USING: math namespaces prettyprint ;
IN: dynamic-scope

SYMBOL: scale
2 scale set-global

: scaled ( value -- result )
    scale get * ;

: with-scale-ten ( value -- result )
    [ 10 scale set scaled ] with-scope ;

4 scaled .          ! 8
4 with-scale-ten .  ! 40
