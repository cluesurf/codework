-module(pattern_matching).
-export([classify_score/1]).

classify_score(100) ->
    "perfect";
classify_score(Score) when Score >= 80, Score =< 99 ->
    "strong";
classify_score(Score) when Score >= 60, Score =< 79 ->
    "passing";
classify_score(_Score) ->
    "retry".
