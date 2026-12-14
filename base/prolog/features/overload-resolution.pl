% Prolog resolves predicates by arity (describe/2 vs describe/3) and type guards.
describe(Value, Result) :-
    integer(Value),
    !,
    format(string(Result), 'int: ~d', [Value]).
describe(Value, Result) :-
    string(Value),
    format(string(Result), 'text: ~s', [Value]).

describe(First, Second, Result) :-
    Sum is First + Second,
    format(string(Result), 'pair: ~d', [Sum]).

main :-
    describe(42, IntText),
    describe("hi", StrText),
    describe(3, 4, PairText),
    IntText == "int: 42",
    StrText == "text: hi",
    PairText == "pair: 7",
    format('~s | ~s | ~s~n', [IntText, StrText, PairText]).
