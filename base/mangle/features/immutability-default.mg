# Bindings in Mangle are immutable by default; state changes use explicit steps.
Decl base_value(V) bound [/number].
Decl next_value(V) bound [/number].
Decl counter(Step, Value) bound [/number, /number].

base_value(10).
next_value(Next) :- base_value(Base), Next = fn:plus(Base, 5).

counter(0, 0).
counter(Step, Next) :- counter(Prev, Val), :lt(Prev, 2), Step = fn:plus(Prev, 1), Next = fn:plus(Val, 1).
