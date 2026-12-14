:- dynamic probe_count/1.

safe_divides(Divisor, Dividend) :-
    Divisor =\= 0,
    0 =:= Dividend mod Divisor.

probe_side_effect :-
    retract(probe_count(Count)),
    Next is Count + 1,
    assertz(probe_count(Next)).

main :-
    retractall(probe_count(_)),
    assertz(probe_count(0)),
    \+ safe_divides(0, 10),
    once((true ; probe_side_effect)),
    probe_count(Count),
    Count =:= 0,
    format('safe_divides(0,10)=false probe_count=~d~n', [Count]).
