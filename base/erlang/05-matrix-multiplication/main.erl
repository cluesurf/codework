#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

main([FilePath | _]) ->
    case file:read_file(FilePath) of
        {ok, Bytes} ->
            Tokens = binary:split(Bytes, [<<" ">>, <<"\t">>, <<"\n">>, <<"\r">>, <<11>>, <<12>>], [global, trim_all]),
            case parse_matrices(Tokens) of
                {ok, Size, Left, Right} ->
                    Mid = Size div 2,
                    {Trace, Sum, C00, CMid, CLast} =
                        multiply_cells(Left, Right, Size, Mid, 0, 0, 0.0, 0.0, 0.0, 0.0, 0.0),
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
    io:format(standard_error, "Usage: main.erl <input_file>~n", []),
    halt(1).

parse_matrices([SizeTok | Rest]) ->
    case string:to_integer(binary_to_list(SizeTok)) of
        {Size, []} when Size > 0 ->
            Count = Size * Size,
            case take_floats(Rest, Count, []) of
                {ok, LeftVals, AfterLeft} ->
                    case take_floats(AfterLeft, Count, []) of
                        {ok, RightVals, _} ->
                            {ok, Size, list_to_tuple(LeftVals), list_to_tuple(RightVals)};
                        error ->
                            error
                    end;
                error ->
                    error
            end;
        _ ->
            error
    end;
parse_matrices([]) ->
    error.

parse_number(Token) ->
    Str = binary_to_list(Token),
    case string:to_float(Str) of
        {Value, []} ->
            {ok, Value};
        _ ->
            case string:to_integer(Str) of
                {IntVal, []} ->
                    {ok, float(IntVal)};
                _ ->
                    Normalized = normalize_float_str(Str),
                    case string:to_float(Normalized) of
                        {Value, []} -> {ok, Value};
                        _ -> error
                    end
            end
    end.

normalize_float_str("." ++ Rest) ->
    "0." ++ Rest;
normalize_float_str("-." ++ Rest) ->
    "-0." ++ Rest;
normalize_float_str("+." ++ Rest) ->
    "0." ++ Rest;
normalize_float_str(Str) ->
    insert_dot_before_exp(Str, false).

insert_dot_before_exp([], _HasDot) ->
    [];
insert_dot_before_exp([$. | Rest], _HasDot) ->
    [$. | insert_dot_before_exp(Rest, true)];
insert_dot_before_exp([E | Rest], false) when E =:= $e; E =:= $E ->
    [$., $0, E | Rest];
insert_dot_before_exp([C | Rest], HasDot) ->
    [C | insert_dot_before_exp(Rest, HasDot)].

take_floats(Tokens, Remaining, Acc) when Remaining =< 0 ->
    {ok, lists:reverse(Acc), Tokens};
take_floats([Head | Tail], Remaining, Acc) ->
    case parse_number(Head) of
        {ok, Value} -> take_floats(Tail, Remaining - 1, [Value | Acc]);
        error -> error
    end;
take_floats([], _Remaining, _Acc) ->
    error.

dot_product(_Left, _Right, Size, _RowBase, _Col, K, Acc) when K >= Size ->
    Acc;
dot_product(Left, Right, Size, RowBase, Col, K, Acc) ->
    A = element(RowBase + K + 1, Left),
    B = element(K * Size + Col + 1, Right),
    dot_product(Left, Right, Size, RowBase, Col, K + 1, Acc + A * B).

multiply_cells(_Left, _Right, Size, _Mid, Row, _Col, Trace, Sum, C00, CMid, CLast)
  when Row >= Size ->
    {Trace, Sum, C00, CMid, CLast};
multiply_cells(Left, Right, Size, Mid, Row, Col, Trace, Sum, C00, CMid, CLast)
  when Col >= Size ->
    multiply_cells(Left, Right, Size, Mid, Row + 1, 0, Trace, Sum, C00, CMid, CLast);
multiply_cells(Left, Right, Size, Mid, Row, Col, Trace, Sum, C00, CMid, CLast) ->
    Value = dot_product(Left, Right, Size, Row * Size, Col, 0, 0.0),
    NextTrace = case Row =:= Col of true -> Trace + Value; false -> Trace end,
    NextC00 = case Row =:= 0 andalso Col =:= 0 of true -> Value; false -> C00 end,
    NextCMid = case Row =:= Mid andalso Col =:= Mid of true -> Value; false -> CMid end,
    NextCLast = case Row =:= Size - 1 andalso Col =:= Size - 1 of true -> Value; false -> CLast end,
    multiply_cells(
        Left,
        Right,
        Size,
        Mid,
        Row,
        Col + 1,
        NextTrace,
        Sum + Value,
        NextC00,
        NextCMid,
        NextCLast
    ).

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
