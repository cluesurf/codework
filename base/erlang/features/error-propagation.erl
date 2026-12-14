-module(error_propagation).
-export([parse_port/1, check_privileged/1, open_port/1]).

-spec parse_port(string()) -> {ok, pos_integer()} | {error, string()}.
parse_port(Raw) ->
    case string:to_integer(Raw) of
        {Port, []} when Port >= 1, Port =< 65535 -> {ok, Port};
        _ -> {error, "invalid port"}
    end.

-spec check_privileged(pos_integer()) -> ok | {error, string()}.
check_privileged(Port) when Port < 1024 ->
    {error, "privileged port"};
check_privileged(_Port) ->
    ok.

-spec open_port(string()) -> {ok, pos_integer()} | {error, string()}.
open_port(Raw) ->
    maybe
        {ok, Port} ?= parse_port(Raw),
        ok ?= check_privileged(Port),
        {ok, Port}
    end.
