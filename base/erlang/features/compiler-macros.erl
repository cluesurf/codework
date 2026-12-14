% Enable in callers via: -compile({parse_transform, compiler_macros}).
% Folds constant calls like square(6) into 36 at compile time.
-module(compiler_macros).
-export([parse_transform/2, square/1]).

parse_transform(Forms, _Options) ->
    [rewrite(Form) || Form <- Forms].

rewrite({call, Line, {atom, _, square}, [{integer, _, N}]}) ->
    {integer, Line, N * N};
rewrite(Tuple) when is_tuple(Tuple) ->
    list_to_tuple([rewrite(Elem) || Elem <- tuple_to_list(Tuple)]);
rewrite(List) when is_list(List) ->
    [rewrite(Elem) || Elem <- List];
rewrite(Other) ->
    Other.

square(X) ->
    X * X.
