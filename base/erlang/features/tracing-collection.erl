-module(tracing_collection).
-export([demo/0]).

build_orphans() ->
    OrphanA = {node, "orphanA", lists:seq(1, 1000)},
    _OrphanB = {node, "orphanB", OrphanA},
    ok.

demo() ->
    Head = #{
        value => "head",
        next => #{
            value => "middle",
            next => #{value => "tail", next => none}
        }
    },
    ok = build_orphans(),
    true = erlang:garbage_collect(self()),
    #{next := #{next := #{value := TailValue}}} = Head,
    TailValue.
