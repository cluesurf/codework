-module(runtime_evaluation).
-export([eval_expr/1, demo/0]).

eval_expr(Source) ->
    {ok, Tokens, _} = erl_scan:string(Source ++ "."),
    {ok, Exprs} = erl_parse:parse_exprs(Tokens),
    {value, Result, _Bindings} = erl_eval:exprs(Exprs, []),
    Result.

demo() ->
    {eval_expr("6 * 7"), eval_expr("10 + 5 * 2")}.
