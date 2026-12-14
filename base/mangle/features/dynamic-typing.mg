# Using /any lets a predicate carry runtime-tagged integers and strings.
Decl slot(Step, Value) bound [/number, /any].

slot(1, 10).
slot(2, "ten").

added(Out) :- slot(1, V), Out = fn:plus(V, 5).
text_slot(V) :- slot(2, V), :match_prefix(V, "t").
