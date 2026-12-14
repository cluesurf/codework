-module(single_assignment_variables).
-export([verify/2, demo/0]).

verify(Consistent, Conflicting) ->
    Answer = 42,
    Answer = Consistent,
    Outcome = try
        Answer = Conflicting
    catch
        error:{badmatch, Conflicting} -> {badmatch, Conflicting}
    end,
    {Answer, Outcome}.

demo() ->
    verify(42, 99).
