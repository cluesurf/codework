run_tasks(RawBaseUrl, Text, Concurrency) ->
    BaseUrl = strip_trailing_slash(unicode:characters_to_binary(RawBaseUrl)),
    Jobs = parse_jobs(Text),
    _ = inets:start(),
    _ = httpc:set_options([
        {max_sessions, Concurrency},
        {max_keep_alive_length, 0},
        {max_pipeline_length, 0}
    ]),
    Unsorted = run_pool(BaseUrl, Concurrency, Jobs, #{}, []),
    lists:sort(
        fun({Id1, _}, {Id2, _}) -> Id1 =< Id2 end,
        Unsorted
    ).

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
