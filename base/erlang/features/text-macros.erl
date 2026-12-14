-module(text_macros).
-export([demo/0]).

-define(MAX_VALUE(A, B), (case (A) > (B) of true -> (A); false -> (B) end)).

demo() ->
    {?MAX_VALUE(10, 25), ?MAX_VALUE(3 + 4, 6)}.
