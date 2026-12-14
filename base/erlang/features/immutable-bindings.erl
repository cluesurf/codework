-module(immutable_bindings).
-export([check_port/2, demo/0]).

check_port(Port, Candidate) ->
    NextPort = Port + 1,
    Reassign = try
        Port = Candidate
    catch
        error:{badmatch, Candidate} -> immutable_binding_error
    end,
    {NextPort, Reassign}.

demo() ->
    check_port(8080, 9090).
