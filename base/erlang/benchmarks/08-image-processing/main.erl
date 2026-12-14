#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

main([InputPath, OutputPath, RawW, RawH | Rest]) ->
    Workers = case Rest of
        [RawWorkers | _] -> max(1, parse_int(RawWorkers, 1));
        [] -> 1
    end,
    case {parse_pos_int(RawW), parse_pos_int(RawH), file:read_file(InputPath)} of
        {{ok, OutW}, {ok, OutH}, {ok, RawBytes}} ->
            case parse_p6(RawBytes) of
                {ok, InW, InH, Payload} ->
                    Gray = list_to_tuple(rgb_to_gray(Payload, InW * InH, [])),
                    Resized = list_to_tuple(
                        run_row_stripes(OutH, Workers, fun(Y0, Y1) ->
                            resize_rows(Gray, InW, InH, OutW, OutH, Y0, Y1, [])
                        end)
                    ),
                    Blurred = list_to_tuple(
                        run_row_stripes(OutH, Workers, fun(Y0, Y1) ->
                            blur_rows(Resized, OutW, OutH, Y0, Y1, [])
                        end)
                    ),
                    Edges = run_row_stripes(OutH, Workers, fun(Y0, Y1) ->
                        sobel_rows(Blurred, OutW, OutH, Y0, Y1, [])
                    end),
                    {MinV, MaxV} = case Edges of
                        [First | Tail] -> find_min_max(Tail, First, First);
                        [] -> {0.0, 0.0}
                    end,
                    Span = MaxV - MinV,
                    {PixelBytes, MinByte, MaxByte, PixelSum} =
                        normalize_pixels(Edges, MinV, Span, 255, 0, 0, []),
                    Header = iolist_to_binary(io_lib:format("P5~n~B ~B~n255~n", [OutW, OutH])),
                    Pgm = <<Header/binary, (list_to_binary(PixelBytes))/binary>>,
                    case file:write_file(OutputPath, Pgm) of
                        ok ->
                            Mean = PixelSum / (OutW * OutH),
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
    io:format(standard_error, "Usage: main.erl <input_ppm> <output_pgm> <out_width> <out_height> [workers]~n", []),
    halt(1).

parse_int(Str, Default) ->
    case string:to_integer(string:trim(Str)) of
        {Value, []} -> Value;
        _ -> Default
    end.

parse_pos_int(Str) when is_list(Str) ->
    case string:to_integer(string:trim(Str)) of
        {Value, []} when Value > 0 -> {ok, Value};
        _ -> error
    end;
parse_pos_int(Bin) when is_binary(Bin) ->
    parse_pos_int(binary_to_list(Bin)).

is_pnm_space(Byte) ->
    Byte =:= 32 orelse Byte =:= 9 orelse Byte =:= 10 orelse Byte =:= 13.

skip_comment(<<10, Rest/binary>>) ->
    Rest;
skip_comment(<<_Byte, Rest/binary>>) ->
    skip_comment(Rest);
skip_comment(<<>>) ->
    <<>>.

skip_pnm_ws(<<Byte, Rest/binary>> = Bytes) ->
    case is_pnm_space(Byte) of
        true ->
            skip_pnm_ws(Rest);
        false ->
            case Byte =:= $# of
                true -> skip_pnm_ws(skip_comment(Rest));
                false -> Bytes
            end
    end;
skip_pnm_ws(<<>>) ->
    <<>>.

read_pnm_token(<<Byte, Rest/binary>> = Bytes, Acc) ->
    case is_pnm_space(Byte) orelse Byte =:= $# of
        true -> {list_to_binary(lists:reverse(Acc)), Bytes};
        false -> read_pnm_token(Rest, [Byte | Acc])
    end;
read_pnm_token(<<>>, Acc) ->
    {list_to_binary(lists:reverse(Acc)), <<>>}.

read_pnm_tokens(Bytes, 0, Acc) ->
    {ok, lists:reverse(Acc), Bytes};
read_pnm_tokens(Bytes, Remaining, Acc) ->
    Trimmed = skip_pnm_ws(Bytes),
    case read_pnm_token(Trimmed, []) of
        {<<>>, _Rest} -> error;
        {Token, Rest} -> read_pnm_tokens(Rest, Remaining - 1, [Token | Acc])
    end.

parse_p6(Bytes) ->
    case read_pnm_tokens(Bytes, 4, []) of
        {ok, [<<"P6">>, WBin, HBin, MaxBin], AfterMaxval} ->
            case {parse_pos_int(WBin), parse_pos_int(HBin), parse_pos_int(MaxBin)} of
                {{ok, Width}, {ok, Height}, {ok, 255}} ->
                    case AfterMaxval of
                        <<_Ws, Payload/binary>> when byte_size(Payload) >= Width * Height * 3 ->
                            {ok, Width, Height, Payload};
                        _ ->
                            error
                    end;
                _ ->
                    error
            end;
        _ ->
            error
    end.

rgb_to_gray(_Bytes, 0, Acc) ->
    lists:reverse(Acc);
rgb_to_gray(<<R, G, B, Rest/binary>>, Remaining, Acc) ->
    Lum = 0.299 * R + 0.587 * G + 0.114 * B,
    rgb_to_gray(Rest, Remaining - 1, [Lum | Acc]);
rgb_to_gray(_Bytes, _Remaining, Acc) ->
    lists:reverse(Acc).

clamp_int(Value, Lo, _Hi) when Value < Lo ->
    Lo;
clamp_int(Value, _Lo, Hi) when Value > Hi ->
    Hi;
clamp_int(Value, _Lo, _Hi) ->
    Value.

build_stripes(TotalRows, _Chunk, Start, _Index, Acc) when Start >= TotalRows ->
    lists:reverse(Acc);
build_stripes(TotalRows, Chunk, Start, Index, Acc) ->
    End = min(Start + Chunk, TotalRows),
    build_stripes(TotalRows, Chunk, End, Index + 1, [{Index, Start, End} | Acc]).

run_row_stripes(TotalRows, Workers, WorkFun) ->
    Active = min(Workers, TotalRows),
    case Active =< 1 of
        true ->
            WorkFun(0, TotalRows);
        false ->
            Chunk = (TotalRows + Active - 1) div Active,
            Stripes = build_stripes(TotalRows, Chunk, 0, 0, []),
            Parent = self(),
            lists:foreach(
                fun({Index, Y0, Y1}) ->
                    spawn(fun() ->
                        Parent ! {stripe_done, Index, WorkFun(Y0, Y1)}
                    end)
                end,
                Stripes
            ),
            Results = collect_stripes(length(Stripes), #{}),
            lists:append([maps:get(I, Results) || I <- lists:seq(0, length(Stripes) - 1)])
    end.

collect_stripes(0, Acc) ->
    Acc;
collect_stripes(Remaining, Acc) ->
    receive
        {stripe_done, Index, Rows} ->
            collect_stripes(Remaining - 1, Acc#{Index => Rows})
    end.

resize_rows(_Gray, _InW, _InH, _OutW, _OutH, Dy, YEnd, Acc) when Dy >= YEnd ->
    lists:reverse(Acc);
resize_rows(Gray, InW, InH, OutW, OutH, Dy, YEnd, Acc) ->
    Sy = case OutH > 1 of
        true -> Dy * (InH - 1) / (OutH - 1);
        false -> 0.0
    end,
    Y0 = floor(Sy),
    Y1 = min(Y0 + 1, InH - 1),
    Fy = Sy - Y0,
    NextAcc = resize_row_cols(Gray, InW, OutW, Y0 * InW, Y1 * InW, Fy, 0, Acc),
    resize_rows(Gray, InW, InH, OutW, OutH, Dy + 1, YEnd, NextAcc).

resize_row_cols(_Gray, _InW, OutW, _RowY0, _RowY1, _Fy, Dx, Acc) when Dx >= OutW ->
    Acc;
resize_row_cols(Gray, InW, OutW, RowY0, RowY1, Fy, Dx, Acc) ->
    Sx = case OutW > 1 of
        true -> Dx * (InW - 1) / (OutW - 1);
        false -> 0.0
    end,
    X0 = floor(Sx),
    X1 = min(X0 + 1, InW - 1),
    Fx = Sx - X0,
    OneMinusFx = 1.0 - Fx,
    OneMinusFy = 1.0 - Fy,
    V00 = element(RowY0 + X0 + 1, Gray),
    V10 = element(RowY0 + X1 + 1, Gray),
    V01 = element(RowY1 + X0 + 1, Gray),
    V11 = element(RowY1 + X1 + 1, Gray),
    Blended =
        OneMinusFx * OneMinusFy * V00 +
        Fx * OneMinusFy * V10 +
        OneMinusFx * Fy * V01 +
        Fx * Fy * V11,
    resize_row_cols(Gray, InW, OutW, RowY0, RowY1, Fy, Dx + 1, [Blended | Acc]).

gauss_weight(-2) -> 1.0;
gauss_weight(2) -> 1.0;
gauss_weight(-1) -> 4.0;
gauss_weight(1) -> 4.0;
gauss_weight(0) -> 6.0.

blur_rows(_Src, _Width, _Height, Y, YEnd, Acc) when Y >= YEnd ->
    lists:reverse(Acc);
blur_rows(Src, Width, Height, Y, YEnd, Acc) ->
    NextAcc = blur_row_cols(Src, Width, Width - 1, Height - 1, Y, 0, Acc),
    blur_rows(Src, Width, Height, Y + 1, YEnd, NextAcc).

blur_row_cols(_Src, Width, _MaxX, _MaxY, _Y, X, Acc) when X >= Width ->
    Acc;
blur_row_cols(Src, Width, MaxX, MaxY, Y, X, Acc) ->
    Value = blur_kernel_y(Src, Width, MaxX, MaxY, X, Y, -2, 0.0),
    blur_row_cols(Src, Width, MaxX, MaxY, Y, X + 1, [Value | Acc]).

blur_kernel_y(_Src, _Width, _MaxX, _MaxY, _X, _Y, Ky, Acc) when Ky > 2 ->
    Acc / 256.0;
blur_kernel_y(Src, Width, MaxX, MaxY, X, Y, Ky, Acc) ->
    Sy = clamp_int(Y + Ky, 0, MaxY),
    Wy = gauss_weight(Ky),
    NextAcc = blur_kernel_x(Src, Sy * Width, MaxX, X, Wy, -2, Acc),
    blur_kernel_y(Src, Width, MaxX, MaxY, X, Y, Ky + 1, NextAcc).

blur_kernel_x(_Src, _RowBase, _MaxX, _X, _Wy, Kx, Acc) when Kx > 2 ->
    Acc;
blur_kernel_x(Src, RowBase, MaxX, X, Wy, Kx, Acc) ->
    Sx = clamp_int(X + Kx, 0, MaxX),
    Pixel = element(RowBase + Sx + 1, Src),
    Weight = Wy * gauss_weight(Kx),
    blur_kernel_x(Src, RowBase, MaxX, X, Wy, Kx + 1, Acc + Pixel * Weight).

sobel_rows(_Src, _Width, _Height, Y, YEnd, Acc) when Y >= YEnd ->
    lists:reverse(Acc);
sobel_rows(Src, Width, Height, Y, YEnd, Acc) ->
    MaxY = Height - 1,
    Ym1 = clamp_int(Y - 1, 0, MaxY) * Width,
    Y0 = Y * Width,
    Yp1 = clamp_int(Y + 1, 0, MaxY) * Width,
    NextAcc = sobel_row_cols(Src, Width, Width - 1, Ym1, Y0, Yp1, 0, Acc),
    sobel_rows(Src, Width, Height, Y + 1, YEnd, NextAcc).

sobel_row_cols(_Src, Width, _MaxX, _Ym1, _Y0, _Yp1, X, Acc) when X >= Width ->
    Acc;
sobel_row_cols(Src, Width, MaxX, Ym1, Y0, Yp1, X, Acc) ->
    Xm1 = clamp_int(X - 1, 0, MaxX),
    Xp1 = clamp_int(X + 1, 0, MaxX),
    P00 = element(Ym1 + Xm1 + 1, Src),
    P10 = element(Ym1 + X + 1, Src),
    P20 = element(Ym1 + Xp1 + 1, Src),
    P01 = element(Y0 + Xm1 + 1, Src),
    P21 = element(Y0 + Xp1 + 1, Src),
    P02 = element(Yp1 + Xm1 + 1, Src),
    P12 = element(Yp1 + X + 1, Src),
    P22 = element(Yp1 + Xp1 + 1, Src),
    Gx = -P00 + P20 - 2.0 * P01 + 2.0 * P21 - P02 + P22,
    Gy = -P00 - 2.0 * P10 - P20 + P02 + 2.0 * P12 + P22,
    Mag = math:sqrt(Gx * Gx + Gy * Gy),
    sobel_row_cols(Src, Width, MaxX, Ym1, Y0, Yp1, X + 1, [Mag | Acc]).

find_min_max([], MinV, MaxV) ->
    {MinV, MaxV};
find_min_max([Head | Tail], MinV, MaxV) ->
    find_min_max(Tail, min(MinV, Head), max(MaxV, Head)).

normalize_pixels([], _MinV, _Span, MinByte, MaxByte, Sum, Acc) ->
    {lists:reverse(Acc), MinByte, MaxByte, Sum};
normalize_pixels([Mag | Rest], MinV, Span, MinByte, MaxByte, Sum, Acc) ->
    Byte = case Span < 1.0e-12 of
        true ->
            0;
        false ->
            Scaled = floor((Mag - MinV) * 255.0 / Span + 0.5),
            clamp_int(Scaled, 0, 255)
    end,
    normalize_pixels(
        Rest,
        MinV,
        Span,
        min(MinByte, Byte),
        max(MaxByte, Byte),
        Sum + Byte,
        [Byte | Acc]
    ).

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
