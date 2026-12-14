% Dialyzer infers sum_doubled() -> non_neg_integer() without manual -spec annotations.
-module(type_inference).
-export([sum_doubled/0]).

sum_doubled() ->
    Numbers = [1, 2, 3],
    Doubled = [N * 2 || N <- Numbers],
    lists:sum(Doubled).
