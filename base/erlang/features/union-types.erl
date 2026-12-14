-module(union_types).
-export([format_id/1, demo/0]).

-type user_id() :: integer() | string().

-spec format_id(user_id()) -> string().
format_id(Id) when is_integer(Id) ->
    "#" ++ integer_to_list(Id);
format_id(Id) when is_list(Id) ->
    "@" ++ Id.

demo() ->
    {format_id(42), format_id("ada")}.
