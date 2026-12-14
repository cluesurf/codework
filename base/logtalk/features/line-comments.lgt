:- object(math).

    :- public(double_value/2).

    % Doubles an integer input and binds Result to the product.
    double_value(N, Result) :-
        Result is N * 2. % multiply input by 2

:- end_object.
