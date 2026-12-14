:- use_module(library(chr)).
:- chr_constraint minimum/1.

minimum(X) \ minimum(Y) <=> X =< Y | true.

main :-
    minimum(7),
    minimum(3),
    minimum(5),
    findall(minimum(Value), find_chr_constraint(minimum(Value)), Store),
    Store == [minimum(3)],
    writeln(Store).
