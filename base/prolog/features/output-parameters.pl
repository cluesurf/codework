% Prolog binds output parameters by unifying unbound logic variables.
try_parse_port(Text, Port, true) :-
    catch(number_string(Port, Text), _, fail),
    integer(Port),
    !.
try_parse_port(_, 0, false).

main :-
    try_parse_port("8080", Port1, Ok1),
    try_parse_port("abc", Port2, Ok2),
    Ok1 == true,
    Port1 =:= 8080,
    Ok2 == false,
    Port2 =:= 0,
    format('(~w, ~d) (~w, ~d)~n', [Ok1, Port1, Ok2, Port2]).
