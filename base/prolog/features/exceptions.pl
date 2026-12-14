parse_positive(Text, Value) :-
    number_string(Value, Text),
    (   Value > 0
    ->  true
    ;   throw(non_positive(Value))
    ).

safe_positive(Text, Result) :-
    catch(parse_positive(Text, Result), non_positive(_), Result = 0).

main :-
    safe_positive("12", Good),
    safe_positive("-4", Fallback),
    Good =:= 12,
    Fallback =:= 0,
    format('~d ~d~n', [Good, Fallback]).
