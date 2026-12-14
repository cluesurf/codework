% Double-quoted distinct objects support \" and \\ escape sequences
fof(greeting_binding, axiom,
    greeting = "Hello, \"world\"\n" ).

fof(distinct_text, axiom,
    plain = "Hello, world" ).

fof(greeting_check, conjecture,
    greeting = "Hello, \"world\"\n" & greeting != plain ).
