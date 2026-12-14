#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

main([FilePath | Rest]) ->
    TopN = case Rest of
        [RawTop | _] -> max(0, parse_int(RawTop, 10));
        [] -> 10
    end,
    case file:read_file(FilePath) of
        {ok, Bytes} ->
            {Counts, Total} = scan_bytes(Bytes, [], #{}, 0),
            Sorted = lists:sort(
                fun({W1, C1}, {W2, C2}) ->
                    if
                        C1 =/= C2 -> C1 > C2;
                        true -> W1 =< W2
                    end
                end,
                maps:to_list(Counts)
            ),
            TopEntries = lists:sublist(Sorted, TopN),
            lists:foreach(
                fun({Word, Count}) ->
                    io:format("~s ~B~n", [Word, Count])
                end,
                TopEntries
            ),
            io:format("total ~B unique ~B~n", [Total, map_size(Counts)]);
        {error, _Reason} ->
            io:format(standard_error, "Failed to read file: ~s~n", [FilePath]),
            halt(1)
    end;
main([]) ->
    io:format(standard_error, "Usage: main.erl <input_file> [top_n]~n", []),
    halt(1).

parse_int(Str, Default) ->
    case string:to_integer(string:trim(Str)) of
        {Value, []} -> Value;
        _ -> Default
    end.

scan_bytes(<<Byte, Rest/binary>>, Current, Counts, Total)
  when Byte >= $A, Byte =< $Z ->
    scan_bytes(Rest, [Byte + 32 | Current], Counts, Total);
scan_bytes(<<Byte, Rest/binary>>, Current, Counts, Total)
  when Byte >= $a, Byte =< $z ->
    scan_bytes(Rest, [Byte | Current], Counts, Total);
scan_bytes(<<_Byte, Rest/binary>>, [], Counts, Total) ->
    scan_bytes(Rest, [], Counts, Total);
scan_bytes(<<_Byte, Rest/binary>>, Current, Counts, Total) ->
    Word = list_to_binary(lists:reverse(Current)),
    NextCounts = maps:update_with(Word, fun(C) -> C + 1 end, 1, Counts),
    scan_bytes(Rest, [], NextCounts, Total + 1);
scan_bytes(<<>>, [], Counts, Total) ->
    {Counts, Total};
scan_bytes(<<>>, Current, Counts, Total) ->
    Word = list_to_binary(lists:reverse(Current)),
    NextCounts = maps:update_with(Word, fun(C) -> C + 1 end, 1, Counts),
    {NextCounts, Total + 1}.
