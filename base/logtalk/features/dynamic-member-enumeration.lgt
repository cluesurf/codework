:- object(user).
    :- public([id/1, name/1, active/1]).
    id(7).
    name('Ada').
    active(true).
:- end_object.

:- object(inspector).
    :- public(member_names/2).
    member_names(Object, Sorted) :-
        findall(Name, (
            Object::current_predicate(Name/Arity),
            functor(Head, Name, Arity),
            Object::predicate_property(Head, public)
        ), Names),
        sort(Names, Sorted).
:- end_object.
