% Logic variables are immutable single-assignment bindings by default.
% Controlled mutable state requires an explicit mechanism such as nb_setval/2.
increment_counter :-
    nb_getval(counter, Current),
    Updated is Current + 1,
    nb_setval(counter, Updated).

main :-
    Base = 10,
    Next is Base + 5,
    \+ (Base = 20),
    nb_setval(counter, 0),
    increment_counter,
    increment_counter,
    nb_getval(counter, Count),
    Count =:= 2,
    format('base=~d next=~d count=~d~n', [Base, Next, Count]).
