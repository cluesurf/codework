:- object(safe_sum).

    :- public(sum_and_extend/2).

    % Immutable logic terms eliminate aliasing and dangling pointers.
    sum_and_extend(Before, AfterLen) :-
        Items = [10, 20, 30],
        sum_list(Items, Before),
        Extended = [40|Items],
        length(Extended, AfterLen).

    sum_list([], 0).
    sum_list([H|T], Sum) :-
        sum_list(T, Rest),
        Sum is H + Rest.

:- end_object.
