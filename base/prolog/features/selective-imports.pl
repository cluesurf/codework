% stats.pl defines and exports min/3, max/3, and abs/2:
%   :- module(stats, [min/3, max/3, abs/2]).
:- module(selective_imports, [bounds/4, main/0]).
:- use_module(stats, [min/3, max/3]).

bounds(A, B, Lowest, Highest) :-
    min(A, B, Lowest),
    max(A, B, Highest).
    % Referencing abs(-3, _) raises existence_error because abs/2 is not imported.

main :-
    bounds(3, 7, Lowest, Highest),
    Lowest =:= 3,
    Highest =:= 7,
    format('min=~d max=~d~n', [Lowest, Highest]).
