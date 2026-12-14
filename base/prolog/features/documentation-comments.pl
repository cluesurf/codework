:- module(documentation_comments, [double/2, main/0]).

%%! double(+Number:number, -Result:number) is det.
%
%  Computes twice the given numeric value.
%
%  @arg Number Input value to be doubled.
%  @arg Result Output unified with `Number * 2`.
double(Number, Result) :-
    Result is Number * 2.

main :-
    double(6, Result),
    Result =:= 12,
    format('double(6) = ~d~n', [Result]).
