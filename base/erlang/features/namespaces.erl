% In csv.erl:
%   -module(csv).
%   -export([format/1]).
%   format(Items) -> lists:flatten(lists:join(",", Items)).
%
% In tsv.erl:
%   -module(tsv).
%   -export([format/1]).
%   format(Items) -> lists:flatten(lists:join("\t", Items)).

-module(namespaces).
-export([demo/0]).

demo() ->
    {csv:format(["a", "b"]), tsv:format(["a", "b"])}.
