Decl port(P) bound [/number].
Decl next_port(P) bound [/number].

port(8080).

# Logical variables are single-assignment; binding Port to 9090 fails unification.
next_port(Next) :-
  port(Port),
  Next = fn:plus(Port, 1).
