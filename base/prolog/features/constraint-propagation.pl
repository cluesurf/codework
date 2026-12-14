:- use_module(library(chr)).
:- chr_constraint leq/2.

leq(X, Y), leq(Y, Z) ==> leq(X, Z).

main :-
    leq(a, b),
    leq(b, c),
    findall(leq(U, V), find_chr_constraint(leq(U, V)), Store),
    memberchk(leq(a, b), Store),
    memberchk(leq(b, c), Store),
    memberchk(leq(a, c), Store),
    writeln(Store).
