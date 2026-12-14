#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

main([RawBaseUrl, JobsPath | Rest]) ->
    Concurrency = case Rest of
        [RawConc | _] -> max(1, parse_int(RawConc, 4));
        [] -> 4
    end,
    case file:read_file(JobsPath) of
        {ok, Bytes} ->
            case unicode:characters_to_binary(Bytes) of
                Text when is_binary(Text) ->
                    BaseUrl = strip_trailing_slash(unicode:characters_to_binary(RawBaseUrl)),
                    Jobs = parse_jobs(Text),
                    _ = inets:start(),
                    _ = httpc:set_options([
                        {max_sessions, Concurrency},
                        {max_keep_alive_length, 0},
                        {max_pipeline_length, 0}
                    ]),
                    Unsorted = run_pool(BaseUrl, Concurrency, Jobs, #{}, []),
                    Sorted = lists:sort(
                        fun({Id1, _}, {Id2, _}) -> Id1 =< Id2 end,
                        Unsorted
                    ),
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
    io:format(standard_error, "Usage: main.erl <base_url> <jobs_file> <concurrency>~n", []),
    halt(1).

parse_int(Str, Default) ->
    case string:to_integer(string:trim(Str)) of
        {Value, []} -> Value;
        _ -> Default
    end.

strip_trailing_slash(<<>>) ->
    <<>>;
strip_trailing_slash(Bin) ->
    Size = byte_size(Bin),
    case binary:at(Bin, Size - 1) of
        $/ -> strip_trailing_slash(binary:part(Bin, 0, Size - 1));
        _ -> Bin
    end.

parse_jobs(Text) ->
    Lines = binary:split(Text, <<"\n">>, [global]),
    Rev = lists:foldl(
        fun(Raw, Acc) ->
            Line = string:trim(Raw),
            case Line of
                <<>> ->
                    Acc;
                <<"#", _/binary>> ->
                    Acc;
                _ ->
                    Parts = binary:split(Line, [<<" ">>, <<"\t">>], [global, trim_all]),
                    case Parts of
                        [Id, TimeoutBin | _] ->
                            case string:to_integer(binary_to_list(TimeoutBin)) of
                                {TimeoutMs, []} -> [{Id, TimeoutMs} | Acc];
                                _ -> Acc
                            end;
                        _ ->
                            Acc
                    end
            end
        end,
        [],
        Lines
    ),
    lists:reverse(Rev).

run_job(BaseUrl, Id, TimeoutMs) ->
    Url = binary_to_list(<<BaseUrl/binary, "/job/", Id/binary>>),
    Headers = [{"connection", "close"}],
    HttpOptions = [{timeout, TimeoutMs}, {connect_timeout, TimeoutMs}],
    RequestOptions = [{body_format, binary}, {sync, true}],
    Outcome = case httpc:request(get, {Url, Headers}, HttpOptions, RequestOptions) of
        {ok, {{_Version, 200, _Reason}, _RespHeaders, Body}} ->
            Trimmed = string:trim(Body),
            case string:to_integer(binary_to_list(Trimmed)) of
                {Value, []} -> {ok, Value};
                _ -> timeout
            end;
        {ok, {{_Version, Status, _Reason}, _RespHeaders, _Body}} ->
            {http_error, Status};
        {error, _Reason} ->
            timeout
    end,
    {Id, Outcome}.

fill_workers(_BaseUrl, Concurrency, Pending, ActiveMap, _Parent)
  when map_size(ActiveMap) >= Concurrency; Pending =:= [] ->
    {Pending, ActiveMap};
fill_workers(BaseUrl, Concurrency, [{Id, TimeoutMs} | Rest], ActiveMap, Parent) ->
    {Pid, Ref} = spawn_monitor(fun() ->
        Result = run_job(BaseUrl, Id, TimeoutMs),
        Parent ! {job_result, self(), Result}
    end),
    fill_workers(BaseUrl, Concurrency, Rest, ActiveMap#{Pid => {Ref, Id}}, Parent).

run_pool(BaseUrl, Concurrency, Pending, ActiveMap, Done) ->
    {NextPending, NextActive} = fill_workers(BaseUrl, Concurrency, Pending, ActiveMap, self()),
    case map_size(NextActive) of
        0 ->
            Done;
        _ ->
            receive
                {job_result, Pid, Result} ->
                    case maps:take(Pid, NextActive) of
                        {{Ref, _Id}, ReducedActive} ->
                            erlang:demonitor(Ref, [flush]),
                            run_pool(BaseUrl, Concurrency, NextPending, ReducedActive, [Result | Done]);
                        error ->
                            run_pool(BaseUrl, Concurrency, NextPending, NextActive, Done)
                    end;
                {'DOWN', _Ref, process, Pid, Reason} when Reason =/= normal ->
                    case maps:take(Pid, NextActive) of
                        {{_R, Id}, ReducedActive} ->
                            run_pool(BaseUrl, Concurrency, NextPending, ReducedActive, [{Id, timeout} | Done]);
                        error ->
                            run_pool(BaseUrl, Concurrency, NextPending, NextActive, Done)
                    end
            end
    end.
