solve_matrix(Bytes) ->
    Tokens = binary:split(Bytes, [<<" ">>, <<"\t">>, <<"\n">>, <<"\r">>, <<11>>, <<12>>], [global, trim_all]),
    case parse_matrices(Tokens) of
        {ok, Size, Left, Right} ->
            RightT = transpose_matrix(Right, Size),
            Mid = Size div 2,
            {Trace, Sum, C00, CMid, CLast} =
                multiply_cells(Left, RightT, Size, Mid, 0, 0, 0.0, 0.0, 0.0, 0.0, 0.0),
            {ok, Size, Trace, Sum, C00, CMid, CLast};
        error ->
            error
    end.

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

transpose_matrix(Matrix, Size) ->
    list_to_tuple(transpose_loop(Matrix, Size, Size - 1, Size - 1, [])).

transpose_loop(_Matrix, _Size, Col, _Row, Acc) when Col < 0 ->
    Acc;
transpose_loop(Matrix, Size, Col, Row, Acc) when Row < 0 ->
    transpose_loop(Matrix, Size, Col - 1, Size - 1, Acc);
transpose_loop(Matrix, Size, Col, Row, Acc) ->
    Val = element(Row * Size + Col + 1, Matrix),
    transpose_loop(Matrix, Size, Col, Row - 1, [Val | Acc]).

dot_product(_Left, _RightT, _LeftIdx, _RightIdx, 0, Acc) ->
    Acc;
dot_product(Left, RightT, LeftIdx, RightIdx, Remaining, Acc) ->
    A = element(LeftIdx, Left),
    B = element(RightIdx, RightT),
    dot_product(Left, RightT, LeftIdx + 1, RightIdx + 1, Remaining - 1, Acc + A * B).

multiply_cells(_Left, _RightT, Size, _Mid, Row, _Col, Trace, Sum, C00, CMid, CLast)
  when Row >= Size ->
    {Trace, Sum, C00, CMid, CLast};
multiply_cells(Left, RightT, Size, Mid, Row, Col, Trace, Sum, C00, CMid, CLast)
  when Col >= Size ->
    multiply_cells(Left, RightT, Size, Mid, Row + 1, 0, Trace, Sum, C00, CMid, CLast);
multiply_cells(Left, RightT, Size, Mid, Row, Col, Trace, Sum, C00, CMid, CLast) ->
    Value = dot_product(Left, RightT, Row * Size + 1, Col * Size + 1, Size, 0.0),
    NextTrace = case Row =:= Col of true -> Trace + Value; false -> Trace end,
    NextC00 = case Row =:= 0 andalso Col =:= 0 of true -> Value; false -> C00 end,
    NextCMid = case Row =:= Mid andalso Col =:= Mid of true -> Value; false -> CMid end,
    NextCLast = case Row =:= Size - 1 andalso Col =:= Size - 1 of true -> Value; false -> CLast end,
    multiply_cells(
        Left,
        RightT,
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
