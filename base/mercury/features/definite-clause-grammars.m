:- module definite_clause_grammars.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module bool, list.

:- type token
    --->    hello
    ;       world
    ;       hi
    ;       there
    ;       moon.

:- pred greeting(list(token)::in, list(token)::out) is semidet.
greeting -->
    (   [hello], [world]
    ;   [hi], [there]
    ).

:- pred phrase(pred(list(T), list(T)), list(T)).
:- mode phrase(in(pred(in, out) is semidet), in) is semidet.
phrase(Rule, Tokens) :-
    Rule(Tokens, []).

main(!IO) :-
    First = ( if phrase(greeting, [hello, world]) then yes else no ),
    Second = ( if phrase(greeting, [hello, moon]) then yes else no ),
    io.write_line({First, Second}, !IO).
