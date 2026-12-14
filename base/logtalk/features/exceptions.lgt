:- object(parser).

    :- public([parse_positive/2, parse_or_zero/2]).

    parse_positive(Text, Value) :-
        atom_number(Text, Value),
        (Value > 0 -> true ; throw(non_positive(Value))).

    parse_or_zero(Text, Result) :-
        catch(parse_positive(Text, Result), non_positive(_), Result = 0).

:- end_object.
