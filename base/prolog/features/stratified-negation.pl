:- table manager/1, non_manager/1.

employee("Ada").
employee("Ben").
employee("Cam").

manager("Ada").

% Tabled negation (tnot/1) settles stratum 0 (manager/1) before non_manager/1.
% Cyclic negation such as `self(X) :- tnot(self(X))` is unstratifiable and yields
% an undefined truth value under SWI-Prolog's Well-Founded Semantics.
non_manager(Person) :-
    employee(Person),
    tnot(manager(Person)).

main :-
    findall(Person, non_manager(Person), NonManagers),
    NonManagers == ["Ben", "Cam"],
    writeln(NonManagers).
