% Single-quoted atomic words escape reserved keywords and special names
fof(escaped_type_binding, axiom,
    'type' = "widget" ).

fof(escaped_class_binding, axiom,
    'class' = 'type' ).

fof(escaped_lookup, conjecture,
    'class' = "widget" ).
