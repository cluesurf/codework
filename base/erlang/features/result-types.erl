-module(result_types).
-export([parse_port/1, demo/0]).

-type result(Value, Reason) :: {ok, Value} | {error, Reason}.

-spec parse_port(string()) -> result(1..65535, string()).
parse_port(Text) ->
    case string:to_integer(Text) of
        {Port, []} when Port >= 1, Port =< 65535 ->
            {ok, Port};
        {_Port, []} ->
            {error, "out of range"};
        _ ->
            {error, "invalid port"}
    end.

demo() ->
    {parse_port("8080"), parse_port("0"), parse_port("abc")}.
