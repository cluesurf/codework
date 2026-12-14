% Terms carry runtime type tags without static variable type declarations.
dynamic_sequence([Sum, Length]) :-
    nb_setval(slot, 10),
    nb_getval(slot, IntegerValue),
    Sum is IntegerValue + 5,
    nb_setval(slot, "ten"),
    nb_getval(slot, StringValue),
    string_length(StringValue, Length).

main :-
    dynamic_sequence(Results),
    Results == [15, 3],
    writeln(Results).
