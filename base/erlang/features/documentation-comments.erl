-module(documentation_comments).
-moduledoc "Numeric helper functions.".
-export([double/1]).

-doc """
Doubles the given integer `N` and returns `2 * N`.
""".
-spec double(integer()) -> integer().
double(N) ->
    N * 2.
