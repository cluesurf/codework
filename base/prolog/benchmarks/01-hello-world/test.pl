:- consult(code).

main :-
    hello_message(Msg),
    write(Msg),
    nl,
    halt(0).
