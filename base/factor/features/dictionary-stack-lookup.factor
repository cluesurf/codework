USING: namespaces prettyprint ;
IN: dictionary-stack-lookup

SYMBOL: rate

: demo-dictionary-stack ( -- )
    2 rate set
    H{ { rate 5 } } [ rate get . ] bind  ! 5 (resolved from overlay)
    rate get . ;                          ! 2 (reverted after pop)

demo-dictionary-stack
