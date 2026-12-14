-module(location_transparent_messaging).
-export([echo_loop/0, send_ping/2, demo/1]).

echo_loop() ->
    receive
        {ping, ReplyTo} ->
            ReplyTo ! "pong",
            echo_loop()
    end.

send_ping(TargetPid, ReplyTo) ->
    TargetPid ! {ping, ReplyTo},
    receive
        Reply -> Reply
    end.

demo(RemoteNode) ->
    LocalPid = spawn(fun echo_loop/0),
    RemotePid = spawn(RemoteNode, ?MODULE, echo_loop, []),
    {send_ping(LocalPid, self()), send_ping(RemotePid, self())}.
