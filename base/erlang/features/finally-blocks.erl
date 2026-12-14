-module(finally_blocks).
-export([run_with_cleanup/2, demo/1]).

run_with_cleanup(ShouldFail, LogPid) ->
    try
        LogPid ! "open",
        case ShouldFail of
            true -> error(operation_failed);
            false -> ok
        end
    after
        LogPid ! "closed"
    end.

demo(ShouldFail) ->
    Outcome = try
        run_with_cleanup(ShouldFail, self())
    catch
        error:Reason -> {error, Reason}
    end,
    First = receive Msg1 -> Msg1 end,
    Second = receive Msg2 -> Msg2 end,
    {Outcome, [First, Second]}.
