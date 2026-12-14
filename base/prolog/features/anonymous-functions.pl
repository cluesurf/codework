:- use_module(library(yall)).

make_adder(Step, {Step}/[Value, Result]>>(Result is Value + Step)).

main :-
    make_adder(5, AddFive),
    call(AddFive, 7, First),
    make_adder(10, AddTen),
    call(AddTen, 3, Second),
    First =:= 12,
    Second =:= 13,
    format('~d ~d~n', [First, Second]).
