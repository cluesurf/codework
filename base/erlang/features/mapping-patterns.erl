-module(mapping_patterns).
-export([handle/1, demo/0]).

handle(#{"type" := "click", "x" := X}) ->
    X;
handle(_Event) ->
    -1.

demo() ->
    {
        handle(#{"type" => "click", "x" => 42, "y" => 9}),
        handle(#{"type" => "hover", "x" => 10})
    }.
