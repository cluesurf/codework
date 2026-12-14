USING: accessors classes.tuple kernel locals memory prettyprint sequences ;
IN: tracing-collection

TUPLE: node value next ;

:: make-orphan-cycle ( -- )
    "orphan-a" f node boa :> a
    "orphan-b" a node boa :> b
    b a next<< ;

:: demo-tracing-gc ( -- )
    "tail" f node boa
    "middle" swap node boa
    "head" swap node boa :> head
    make-orphan-cycle
    gc
    head next>> next>> value>> .    ! "tail"
    [ node? ] instances length . ;  ! 3 (orphan cycle reclaimed)

demo-tracing-gc
