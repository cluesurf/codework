:- use_module(library(arithmetic)).

% Lower numeric precedence binds tighter in Prolog (+ has precedence 500).
:- op(300, yfx, +++).
:- arithmetic_function((+++)/2).

'+++'(Left, Right, Result) :-
    Result is Left * Right + 1.

main :-
    First is 1 + 2 +++ 3,
    Second is 2 +++ 3 + 1,
    First =:= 8,
    Second =:= 8,
    format('1 + 2 +++ 3 = ~d, 2 +++ 3 + 1 = ~d~n', [First, Second]).
