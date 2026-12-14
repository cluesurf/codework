module ImmutableBindings

let port : int = 8080
let next_port : int = port + 1

// Plain let-bindings in F* are immutable values rather than mutable cells:
// writing `port := 9090` fails at compile time because `port` has type `int`, not `ref int`.

let verify_port () : Lemma (port == 8080 /\ next_port == 8081) = ()
