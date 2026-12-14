-module(map_literals).
-export([lookup_port/1, demo/0]).

lookup_port(Service) ->
    Ports = #{"http" => 80, "https" => 443, "ssh" => 22},
    maps:get(Service, Ports).

demo() ->
    {lookup_port("https"), lookup_port("ssh")}.
