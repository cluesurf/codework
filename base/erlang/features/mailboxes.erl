-module(mailboxes).
-export([drain_mailbox/0]).

drain(0, Acc) ->
    lists:reverse(Acc);
drain(Remaining, Acc) ->
    receive
        {_Tag, Value} -> drain(Remaining - 1, [Value | Acc])
    end.

drain_mailbox() ->
    Parent = self(),
    Worker = spawn(fun() -> Parent ! {drained, drain(3, [])} end),
    Worker ! {"first", 1},
    Worker ! {"second", 2},
    Worker ! {"third", 3},
    receive
        {drained, Values} -> Values
    end.
