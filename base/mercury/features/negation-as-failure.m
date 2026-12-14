:- module negation_as_failure.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module bool.

:- type species
    --->    robin
    ;       penguin.

:- pred bird(species::in) is semidet.
bird(robin).
bird(penguin).

:- pred flightless(species::in) is semidet.
flightless(penguin).

:- pred can_fly(species::in) is semidet.
can_fly(Species) :-
    bird(Species),
    not flightless(Species).

main(!IO) :-
    Robin = ( if can_fly(robin) then yes else no ),
    Penguin = ( if can_fly(penguin) then yes else no ),
    io.write_line({Robin, Penguin}, !IO).
