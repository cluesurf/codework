#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

-include("code.erl").

main([RawBaseUrl, JobsPath | Rest]) ->
    Concurrency = case Rest of
        [RawConc | _] -> max(1, parse_int(RawConc, 4));
        [] -> 4
    end,
    case file:read_file(JobsPath) of
        {ok, Bytes} ->
            case unicode:characters_to_binary(Bytes) of
                Text when is_binary(Text) ->
                    Sorted = run_tasks(RawBaseUrl, Text, Concurrency),
                    {OkCount, FailCount, Checksum} = lists:foldl(
                        fun({Id, Outcome}, {OkN, FailN, Total}) ->
                            case Outcome of
                                {ok, Value} ->
                                    io:format("~s ok ~B~n", [Id, Value]),
                                    {OkN + 1, FailN, Total + Value};
                                {http_error, Status} ->
                                    io:format("~s http_error ~B~n", [Id, Status]),
                                    {OkN, FailN + 1, Total};
                                timeout ->
                                    io:format("~s timeout~n", [Id]),
                                    {OkN, FailN + 1, Total}
                            end
                        end,
                        {0, 0, 0},
                        Sorted
                    ),
                    io:format("completed ~B failed ~B checksum ~B~n", [OkCount, FailCount, Checksum]);
                _ ->
                    io:format(standard_error, "Jobs file is not valid UTF-8: ~s~n", [JobsPath]),
                    halt(1)
            end;
        {error, _Reason} ->
            io:format(standard_error, "Failed to read jobs file: ~s~n", [JobsPath]),
            halt(1)
    end;
main(_) ->
    io:format(standard_error, "Usage: test.erl <base_url> <jobs_file> <concurrency>~n", []),
    halt(1).

parse_int(Str, Default) ->
    case string:to_integer(string:trim(Str)) of
        {Value, []} -> Value;
        _ -> Default
    end.
