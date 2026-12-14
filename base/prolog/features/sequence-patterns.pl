ends_sum([], 0) :- !.
ends_sum([Only], Only) :- !.
ends_sum([First | Rest], Sum) :-
    append(_Middle, [Last], Rest),
    Sum is First + Last.

main :-
    ends_sum([10, 20, 30, 5], R1),
    ends_sum([9], R2),
    ends_sum([], R3),
    R1 =:= 15,
    R2 =:= 9,
    R3 =:= 0,
    format('~d ~d ~d~n', [R1, R2, R3]).
