USING: eval namespaces ;
IN: interactive-repl

! Interactive Factor Listener session:
! IN: scratchpad SYMBOL: x 21 x set
! IN: scratchpad x get 2 * .
! 42

: run-repl-session ( -- )
    [
        "USING: namespaces ; IN: interactive-repl SYMBOL: x 21 x set" eval( -- )
        "USING: math namespaces prettyprint interactive-repl ; x get 2 * ." eval( -- )
    ] with-scope ;

run-repl-session
