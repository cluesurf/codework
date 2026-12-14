-module(codework_erpc_ffi).
-export([send_safe/3, receive_response/3]).

send_safe(Node, Fun, Fallback) ->
    erpc:send_request(Node, fun() ->
        try
            Fun()
        catch
            _:_ -> Fallback
        end
    end).

receive_response(Collection, TimeoutMs, Delete) ->
    try erpc:receive_response(Collection, TimeoutMs, Delete) of
        {Result, Label, NewCollection} ->
            {ok, {Result, Label, NewCollection}};
        timeout ->
            {error, nil};
        no_request ->
            {error, nil}
    catch
        _:_ ->
            {error, nil}
    end.
