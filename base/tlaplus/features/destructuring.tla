---- MODULE Destructuring ----
EXTENDS Integers

Point == <<3, 4>>
Pair == <<"Ada", 42>>

Summary ==
    [<<x, y>> \in {Point} |->
        [<<name, score>> \in {Pair} |->
            [x |-> x, y |-> y, name |-> name, score |-> score]
        ][Pair]
    ][Point]
====
