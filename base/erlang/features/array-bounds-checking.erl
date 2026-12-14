-module(array_bounds_checking).
-export([read_at/2, demo/0]).

read_at(Nums, Index) ->
    Fixed = array:fix(array:from_list(Nums)),
    array:get(Index, Fixed).

demo() ->
    Valid = read_at([10, 20, 30], 2),
    OutOfBounds = try
        read_at([10, 20, 30], 5)
    catch
        error:badarg -> bounds_error
    end,
    {Valid, OutOfBounds}.
