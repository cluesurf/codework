#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

-include("code.erl").

main([InputPath, OutputPath, RawW, RawH | Rest]) ->
    Workers = case Rest of
        [RawWorkers | _] -> max(1, parse_int(RawWorkers, 1));
        [] -> 1
    end,
    case {parse_pos_int(RawW), parse_pos_int(RawH), file:read_file(InputPath)} of
        {{ok, OutW}, {ok, OutH}, {ok, RawBytes}} ->
            case process_image(RawBytes, OutW, OutH, Workers) of
                {ok, Pgm, MinByte, MaxByte, Mean, PixelSum} ->
                    case file:write_file(OutputPath, Pgm) of
                        ok ->
                            io:format(
                                "dimensions ~Bx~B min ~B max ~B mean ~s sum ~B~n",
                                [OutW, OutH, MinByte, MaxByte, format_fixed4(Mean), PixelSum]
                            );
                        {error, _Reason} ->
                            io:format(standard_error, "Failed to write output PGM: ~s~n", [OutputPath]),
                            halt(1)
                    end;
                error ->
                    io:format(standard_error, "Invalid binary P6 PPM input: ~s~n", [InputPath]),
                    halt(1)
            end;
        _ ->
            io:format(standard_error, "Invalid arguments or unreadable input file~n", []),
            halt(1)
    end;
main(_) ->
    io:format(standard_error, "Usage: test.erl <input_ppm> <output_pgm> <out_width> <out_height> [workers]~n", []),
    halt(1).

parse_int(Str, Default) ->
    case string:to_integer(string:trim(Str)) of
        {Value, []} -> Value;
        _ -> Default
    end.

format_fixed4(Value) ->
    Normalized = case abs(Value) < 1.0e-12 of
        true -> 0.0;
        false -> Value
    end,
    Bin = float_to_binary(Normalized, [{decimals, 4}]),
    case Bin of
        <<"-0.0000">> -> <<"0.0000">>;
        _ -> Bin
    end.
