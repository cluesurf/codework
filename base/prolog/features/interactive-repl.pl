% Interactive SWI-Prolog top-level session (`swipl`):
%   ?- X = 21.
%   X = 21.
%
%   ?- Result is $X * 2.
%   Result = 42.
main :-
    X = 21,
    Result is X * 2,
    Result =:= 42,
    format('result = ~d~n', [Result]).
