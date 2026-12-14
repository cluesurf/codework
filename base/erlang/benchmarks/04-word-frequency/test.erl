#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

-include("code.erl").

main([FilePath | Rest]) ->
    TopN = case Rest of
        [RawTop | _] -> max(0, parse_int(RawTop, 10));
        [] -> 10
    end,
    case file:read_file(FilePath) of
        {ok, Bytes} ->
            {TopEntries, Total, Unique} = word_frequency(Bytes, TopN),
            lists:foreach(
                fun({Word, Count}) ->
                    io:format("~s ~B~n", [Word, Count])
                end,
                TopEntries
            ),
            io:format("total ~B unique ~B~n", [Total, Unique]);
        {error, _Reason} ->
            io:format(standard_error, "Failed to read file: ~s~n", [FilePath]),
            halt(1)
    end;
main([]) ->
    io:format(standard_error, "Usage: test.erl <input_file> [top_n]~n", []),
    halt(1).

parse_int(Str, Default) ->
    case string:to_integer(string:trim(Str)) of
        {Value, []} -> Value;
        _ -> Default
    end.
