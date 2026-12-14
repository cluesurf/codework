#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

-include("code.erl").

main([FilePath | _]) ->
    case file:read_file(FilePath) of
        {ok, Bytes} ->
            case solve_matrix(Bytes) of
                {ok, Size, Trace, Sum, C00, CMid, CLast} ->
                    io:format("size ~B~n", [Size]),
                    io:format("trace ~s~n", [format_fixed6(Trace)]),
                    io:format("sum ~s~n", [format_fixed6(Sum)]),
                    io:format("corners ~s ~s ~s~n", [
                        format_fixed6(C00),
                        format_fixed6(CMid),
                        format_fixed6(CLast)
                    ]);
                error ->
                    io:format(standard_error, "Malformed matrix file: ~s~n", [FilePath]),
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
