-module(propagation_operator).
-export([parse_port/1, sum_ports/2]).

parse_port(Raw) ->
    case string:to_integer(Raw) of
        {Port, []} when Port >= 1, Port =< 65535 -> {ok, Port};
        _ -> {error, "invalid port"}
    end.

sum_ports(First, Second) ->
    maybe
        {ok, PortA} ?= parse_port(First),
        {ok, PortB} ?= parse_port(Second),
        {ok, PortA + PortB}
    end.
