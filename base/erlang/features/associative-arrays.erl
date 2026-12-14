-module(associative_arrays).
-export([lookup_updated_score/1, demo/0]).

lookup_updated_score(Name) ->
    Scores = #{"ada" => 95, "lin" => 88, "sam" => 91},
    Updated = Scores#{"lin" := 92},
    maps:get(Name, Updated).

demo() ->
    {lookup_updated_score("lin"), lookup_updated_score("ada")}.
