% Returns twice the supplied integer value.
double_value(Number, Result) :-
    Result is Number * 2. % Multiply input by 2 to double it.

main :-
    double_value(6, Positive),
    double_value(-3, Negative),
    Positive =:= 12,
    Negative =:= -6,
    format('double_value(6) = ~d, double_value(-3) = ~d~n', [Positive, Negative]).
