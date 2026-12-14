-module(keyword_delimited_blocks).
-export([classify_sign/1]).

classify_sign(N) ->
    if
        N > 0 -> "positive";
        N < 0 -> "negative";
        true -> "zero"
    end.
