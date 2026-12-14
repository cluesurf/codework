-module(mobile_closure_serialization).
-export([make_scaler/1, eval_remote_closure/2, demo/0]).

make_scaler(Multiplier) ->
    fun(Value) -> Value * Multiplier end.

worker_loop() ->
    receive
        {evaluate, Caller, SerializedFun, Input} ->
            Closure = binary_to_term(SerializedFun),
            Caller ! {result, Closure(Input)}
    end.

eval_remote_closure(Multiplier, Input) ->
    Closure = make_scaler(Multiplier),
    Payload = term_to_binary(Closure),
    Worker = spawn(fun worker_loop/0),
    Worker ! {evaluate, self(), Payload, Input},
    receive
        {result, Answer} -> Answer
    end.

demo() ->
    eval_remote_closure(3, 14).
