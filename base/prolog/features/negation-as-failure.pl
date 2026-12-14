bird(robin).
bird(penguin).

flightless(penguin).

can_fly(Animal) :-
    bird(Animal),
    \+ flightless(Animal).

main :-
    (can_fly(robin) -> Robin = true ; Robin = false),
    (can_fly(penguin) -> Penguin = true ; Penguin = false),
    Robin == true,
    Penguin == false,
    format('robin=~w penguin=~w~n', [Robin, Penguin]).
