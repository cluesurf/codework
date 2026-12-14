-module(indent_stripping).
-export([poem/0, inspect_poem/0]).

poem() ->
    """
    first
      second
    """.

inspect_poem() ->
    Poem = poem(),
    Lines = string:split(Poem, "\n", all),
    StartsWithFirst = lists:prefix("first", Poem),
    {Lines, StartsWithFirst}.
