% Run directly with any TPTP prover: vampire hello.p or eprover --auto hello.p
fof(greeting_axiom, axiom,
    output(hello, "Hello, Ada!") ).

fof(greeting_conjecture, conjecture,
    output(hello, "Hello, Ada!") ).
