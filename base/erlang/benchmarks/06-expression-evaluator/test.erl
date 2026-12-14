#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

-include("code.erl").

main([FilePath | _]) ->
    case file:read_file(FilePath) of
        {ok, Bytes} ->
            case unicode:characters_to_binary(Bytes) of
                Text when is_binary(Text) ->
                    Lines = binary:split(Text, <<"\n">>, [global]),
                    lists:foreach(
                        fun(Raw) ->
                            Line = string:trim(Raw),
                            case Line of
                                <<>> ->
                                    ok;
                                <<"#", _/binary>> ->
                                    ok;
                                _ ->
                                    case evaluate_line(Line) of
                                        {ok, Value} ->
                                            io:format("ok ~s~n", [format_fixed6(Value)]);
                                        {error, Err} ->
                                            io:format("error ~s~n", [error_tag(Err)])
                                    end
                            end
                        end,
                        Lines
                    );
                _ ->
                    io:format(standard_error, "Input file is not valid UTF-8: ~s~n", [FilePath]),
                    halt(1)
            end;
        {error, _Reason} ->
            io:format(standard_error, "Failed to read file: ~s~n", [FilePath]),
            halt(1)
    end;
main([]) ->
    io:format(standard_error, "Usage: test.erl <input_file>~n", []),
    halt(1).

format_fixed6(Value) ->
    Normalized = case abs(Value) < 1.0e-12 of
        true -> 0.0;
        false -> Value
    end,
    Bin = float_to_binary(Normalized, [{decimals, 6}]),
    case Bin of
        <<"-0.000000">> -> <<"0.000000">>;
        _ -> Bin
    end.
