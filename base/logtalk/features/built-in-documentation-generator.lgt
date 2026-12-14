:- object(pricing).

    :- info([version is 1:0:0, comment is 'Tax calculation helpers.']).
    :- public(add_tax/3).
    :- mode(add_tax(+float, +float, -float), one).
    :- info(add_tax/3, [
        comment is 'Adds tax at Rate to Price and binds Total.',
        argnames is ['Price', 'Rate', 'Total']
    ]).

    add_tax(Price, Rate, Total) :-
        Total is Price * (1.0 + Rate).

:- end_object.
% Generate docs: ?- {lgtdoc(loader)}, lgtdoc::file(pricing).
