main :-
    current_prolog_flag(argv, Argv),
    parse_args(Argv, InputPpm, OutputPgm, OutW, OutH, Workers),
    load_ppm_gray(InputPpm, InW, InH, Gray),
    bilinear_resize(InW, InH, Gray, OutW, OutH, Resized),
    gaussian_blur(OutW, OutH, Resized, Blurred),
    sobel_edges(OutW, OutH, Blurred, Workers, Edges, MinV, MaxV),
    normalize_and_write_pgm(OutputPgm, OutW, OutH, Edges, MinV, MaxV, MinU8, MaxU8, PixelSum),
    OutCount is OutW * OutH,
    Mean is PixelSum / OutCount,
    format('dimensions ~dx~d min ~d max ~d mean ~4f sum ~d~n',
           [OutW, OutH, MinU8, MaxU8, Mean, PixelSum]),
    halt(0).

parse_args([InAtom, OutAtom, WAtom, HAtom | Rest], InFile, OutFile, OutW, OutH, Workers) :-
    !,
    atom_string(InAtom, InFile),
    atom_string(OutAtom, OutFile),
    catch(atom_number(WAtom, OutW), _, fail),
    catch(atom_number(HAtom, OutH), _, fail),
    integer(OutW), OutW >= 1,
    integer(OutH), OutH >= 1,
    (   Rest = [WorkersAtom | _],
        catch(atom_number(WorkersAtom, WVal), _, fail),
        integer(WVal), WVal >= 1
    ->  Workers = WVal
    ;   Workers = 1
    ).
parse_args(_, _, _, _, _, _) :-
    format(user_error, 'Usage: main.pl <input_ppm> <output_pgm> <out_width> <out_height> [workers]~n', []),
    halt(1).

load_ppm_gray(File, InW, InH, Gray) :-
    catch(
        setup_call_cleanup(
            open(File, read, In, [encoding(octet), type(binary)]),
            read_ppm_stream(In, InW, InH, Gray),
            close(In)
        ),
        Error,
        (   format(user_error, 'Failed to read ~w: ~w~n', [File, Error]),
            halt(1)
        )
    ).

read_ppm_stream(In, InW, InH, Gray) :-
    read_pnm_token(In, Magic),
    Magic == "P6",
    read_pnm_token(In, WStr),
    read_pnm_token(In, HStr),
    read_pnm_token(In, MaxStr),
    number_string(InW, WStr), integer(InW), InW >= 1,
    number_string(InH, HStr), integer(InH), InH >= 1,
    number_string(MaxVal, MaxStr), MaxVal =:= 255,
    Count is InW * InH,
    functor(Gray, gray, Count),
    read_rgb_pixels(1, Count, In, Gray).

read_pnm_token(In, TokenStr) :-
    skip_pnm_ws_and_comments(In, FirstByte),
    collect_pnm_token(FirstByte, In, Codes),
    string_codes(TokenStr, Codes).

skip_pnm_ws_and_comments(In, Byte) :-
    get_byte(In, B),
    (   B =:= -1
    ->  throw(error(eof, _))
    ;   is_pnm_ws(B)
    ->  skip_pnm_ws_and_comments(In, Byte)
    ;   B =:= 0'#
    ->  skip_pnm_comment(In),
        skip_pnm_ws_and_comments(In, Byte)
    ;   Byte = B
    ).

skip_pnm_comment(In) :-
    get_byte(In, B),
    (   (B =:= -1 ; B =:= 10)
    ->  true
    ;   skip_pnm_comment(In)
    ).

collect_pnm_token(B, In, [B | Rest]) :-
    get_byte(In, Next),
    (   (Next =:= -1 ; is_pnm_ws(Next))
    ->  Rest = []
    ;   collect_pnm_token(Next, In, Rest)
    ).

is_pnm_ws(32).
is_pnm_ws(9).
is_pnm_ws(10).
is_pnm_ws(13).

read_rgb_pixels(Idx, Count, _, _) :-
    Idx > Count,
    !.
read_rgb_pixels(Idx, Count, In, Gray) :-
    get_byte(In, R),
    get_byte(In, G),
    get_byte(In, B),
    (   (R =:= -1 ; G =:= -1 ; B =:= -1)
    ->  throw(error(unexpected_eof, _))
    ;   Luma is 0.299 * R + 0.587 * G + 0.114 * B,
        nb_setarg(Idx, Gray, Luma),
        Idx1 is Idx + 1,
        read_rgb_pixels(Idx1, Count, In, Gray)
    ).

bilinear_resize(InW, InH, Gray, OutW, OutH, Resized) :-
    OutCount is OutW * OutH,
    functor(Resized, img, OutCount),
    resize_rows(0, OutH, OutW, InW, InH, Gray, Resized).

resize_rows(DY, OutH, _, _, _, _, _) :-
    DY >= OutH,
    !.
resize_rows(DY, OutH, OutW, InW, InH, Gray, Resized) :-
    (   OutH > 1
    ->  SY is (DY * (InH - 1)) / (OutH - 1)
    ;   SY is 0.0
    ),
    Y0 is floor(SY),
    Y1 is min(Y0 + 1, InH - 1),
    FY is SY - Y0,
    resize_cols(0, OutW, DY, Y0, Y1, FY, InW, Gray, Resized),
    DY1 is DY + 1,
    resize_rows(DY1, OutH, OutW, InW, InH, Gray, Resized).

resize_cols(DX, OutW, _, _, _, _, _, _, _) :-
    DX >= OutW,
    !.
resize_cols(DX, OutW, DY, Y0, Y1, FY, InW, Gray, Resized) :-
    (   OutW > 1
    ->  SX is (DX * (InW - 1)) / (OutW - 1)
    ;   SX is 0.0
    ),
    X0 is floor(SX),
    X1 is min(X0 + 1, InW - 1),
    FX is SX - X0,
    I00 is Y0 * InW + X0 + 1,
    I10 is Y0 * InW + X1 + 1,
    I01 is Y1 * InW + X0 + 1,
    I11 is Y1 * InW + X1 + 1,
    arg(I00, Gray, V00),
    arg(I10, Gray, V10),
    arg(I01, Gray, V01),
    arg(I11, Gray, V11),
    OMX is 1.0 - FX,
    OMY is 1.0 - FY,
    Val is OMX * OMY * V00 + FX * OMY * V10 + OMX * FY * V01 + FX * FY * V11,
    OutIdx is DY * OutW + DX + 1,
    nb_setarg(OutIdx, Resized, Val),
    DX1 is DX + 1,
    resize_cols(DX1, OutW, DY, Y0, Y1, FY, InW, Gray, Resized).

gaussian_blur(W, H, Src, Dst) :-
    Count is W * H,
    functor(Dst, img, Count),
    blur_rows(0, H, W, Src, Dst).

blur_rows(Y, H, _, _, _) :-
    Y >= H,
    !.
blur_rows(Y, H, W, Src, Dst) :-
    blur_cols(0, W, Y, H, Src, Dst),
    Y1 is Y + 1,
    blur_rows(Y1, H, W, Src, Dst).

blur_cols(X, W, _, _, _, _) :-
    X >= W,
    !.
blur_cols(X, W, Y, H, Src, Dst) :-
    blur_ky(-2, Y, X, W, H, Src, 0.0, Acc),
    Val is Acc / 256.0,
    Idx is Y * W + X + 1,
    nb_setarg(Idx, Dst, Val),
    X1 is X + 1,
    blur_cols(X1, W, Y, H, Src, Dst).

blur_ky(KY, _, _, _, _, _, Acc, Acc) :-
    KY > 2,
    !.
blur_ky(KY, Y, X, W, H, Src, Acc0, Acc) :-
    SY is max(0, min(H - 1, Y + KY)),
    gauss_weight(KY, WY),
    RowBase is SY * W,
    blur_kx(-2, X, W, RowBase, WY, Src, Acc0, Acc1),
    KY1 is KY + 1,
    blur_ky(KY1, Y, X, W, H, Src, Acc1, Acc).

blur_kx(KX, _, _, _, _, _, Acc, Acc) :-
    KX > 2,
    !.
blur_kx(KX, X, W, RowBase, WY, Src, Acc0, Acc) :-
    SX is max(0, min(W - 1, X + KX)),
    gauss_weight(KX, WX),
    Idx is RowBase + SX + 1,
    arg(Idx, Src, P),
    Acc1 is Acc0 + P * (WY * WX),
    KX1 is KX + 1,
    blur_kx(KX1, X, W, RowBase, WY, Src, Acc1, Acc).

gauss_weight(-2, 1).
gauss_weight(-1, 4).
gauss_weight(0, 6).
gauss_weight(1, 4).
gauss_weight(2, 1).

sobel_edges(W, H, Blurred, Workers, Edges, MinV, MaxV) :-
    Count is W * H,
    functor(Edges, img, Count),
    (   Workers > 1, H >= 2
    ->  sobel_parallel(W, H, Blurred, Workers, Edges, MinV, MaxV)
    ;   sobel_seq(0, H, W, Blurred, Edges, 1.0e308, -1.0e308, MinV, MaxV)
    ).

sobel_seq(Y, H, _, _, _, MinV, MaxV, MinV, MaxV) :-
    Y >= H,
    !.
sobel_seq(Y, H, W, Blurred, Edges, Min0, Max0, MinV, MaxV) :-
    YM1 is max(0, Y - 1),
    YP1 is min(H - 1, Y + 1),
    sobel_seq_cols(0, W, Y, YM1, YP1, Blurred, Edges, Min0, Max0, Min1, Max1),
    Y1 is Y + 1,
    sobel_seq(Y1, H, W, Blurred, Edges, Min1, Max1, MinV, MaxV).

sobel_seq_cols(X, W, _, _, _, _, _, MinV, MaxV, MinV, MaxV) :-
    X >= W,
    !.
sobel_seq_cols(X, W, Y, YM1, YP1, Blurred, Edges, Min0, Max0, MinV, MaxV) :-
    sobel_pixel(X, W, Y, YM1, YP1, Blurred, Mag),
    Idx is Y * W + X + 1,
    nb_setarg(Idx, Edges, Mag),
    Min1 is min(Min0, Mag),
    Max1 is max(Max0, Mag),
    X1 is X + 1,
    sobel_seq_cols(X1, W, Y, YM1, YP1, Blurred, Edges, Min1, Max1, MinV, MaxV).

sobel_parallel(W, H, Blurred, Workers, Edges, MinV, MaxV) :-
    ActualWorkers is min(Workers, H),
    BaseRows is H // ActualWorkers,
    RemRows is H mod ActualWorkers,
    spawn_sobel_workers(0, ActualWorkers, 0, BaseRows, RemRows, W, H, Blurred, Handles),
    collect_sobel_workers(Handles, W, Edges, 1.0e308, -1.0e308, MinV, MaxV).

spawn_sobel_workers(Idx, Total, _, _, _, _, _, _, []) :-
    Idx >= Total,
    !.
spawn_sobel_workers(Idx, Total, StartY, BaseRows, RemRows, W, H, Blurred, [Tid | Rest]) :-
    (   Idx < RemRows
    ->  Span is BaseRows + 1
    ;   Span is BaseRows
    ),
    EndY is StartY + Span,
    thread_create(sobel_band(StartY, EndY, W, H, Blurred), Tid, []),
    Idx1 is Idx + 1,
    spawn_sobel_workers(Idx1, Total, EndY, BaseRows, RemRows, W, H, Blurred, Rest).

sobel_band(StartY, EndY, W, H, Blurred) :-
    sobel_band_rows(StartY, EndY, W, H, Blurred, Rows),
    thread_exit(Rows).

sobel_band_rows(Y, EndY, _, _, _, []) :-
    Y >= EndY,
    !.
sobel_band_rows(Y, EndY, W, H, Blurred, [row(Y, Mags) | Rest]) :-
    YM1 is max(0, Y - 1),
    YP1 is min(H - 1, Y + 1),
    sobel_band_cols(0, W, Y, YM1, YP1, Blurred, Mags),
    Y1 is Y + 1,
    sobel_band_rows(Y1, EndY, W, H, Blurred, Rest).

sobel_band_cols(X, W, _, _, _, _, []) :-
    X >= W,
    !.
sobel_band_cols(X, W, Y, YM1, YP1, Blurred, [Mag | Rest]) :-
    sobel_pixel(X, W, Y, YM1, YP1, Blurred, Mag),
    X1 is X + 1,
    sobel_band_cols(X1, W, Y, YM1, YP1, Blurred, Rest).

collect_sobel_workers([], _, _, MinV, MaxV, MinV, MaxV).
collect_sobel_workers([Tid | Rest], W, Edges, Min0, Max0, MinV, MaxV) :-
    thread_join(Tid, exited(Rows)),
    store_sobel_rows(Rows, W, Edges, Min0, Max0, Min1, Max1),
    collect_sobel_workers(Rest, W, Edges, Min1, Max1, MinV, MaxV).

store_sobel_rows([], _, _, MinV, MaxV, MinV, MaxV).
store_sobel_rows([row(Y, Mags) | Rest], W, Edges, Min0, Max0, MinV, MaxV) :-
    StartIdx is Y * W + 1,
    store_sobel_mags(Mags, StartIdx, Edges, Min0, Max0, Min1, Max1),
    store_sobel_rows(Rest, W, Edges, Min1, Max1, MinV, MaxV).

store_sobel_mags([], _, _, MinV, MaxV, MinV, MaxV).
store_sobel_mags([Mag | Rest], Idx, Edges, Min0, Max0, MinV, MaxV) :-
    nb_setarg(Idx, Edges, Mag),
    Min1 is min(Min0, Mag),
    Max1 is max(Max0, Mag),
    Idx1 is Idx + 1,
    store_sobel_mags(Rest, Idx1, Edges, Min1, Max1, MinV, MaxV).

sobel_pixel(X, W, Y, YM1, YP1, Blurred, Mag) :-
    XM1 is max(0, X - 1),
    XP1 is min(W - 1, X + 1),
    I00 is YM1 * W + XM1 + 1, arg(I00, Blurred, P00),
    I10 is YM1 * W + X + 1,   arg(I10, Blurred, P10),
    I20 is YM1 * W + XP1 + 1, arg(I20, Blurred, P20),
    I01 is Y * W + XM1 + 1,   arg(I01, Blurred, P01),
    I21 is Y * W + XP1 + 1,   arg(I21, Blurred, P21),
    I02 is YP1 * W + XM1 + 1, arg(I02, Blurred, P02),
    I12 is YP1 * W + X + 1,   arg(I12, Blurred, P12),
    I22 is YP1 * W + XP1 + 1, arg(I22, Blurred, P22),
    GX is -P00 + P20 - 2.0 * P01 + 2.0 * P21 - P02 + P22,
    GY is -P00 - 2.0 * P10 - P20 + P02 + 2.0 * P12 + P22,
    Mag is sqrt(GX * GX + GY * GY).

normalize_and_write_pgm(OutputPgm, OutW, OutH, Edges, MinV, MaxV, MinU8, MaxU8, PixelSum) :-
    Span is MaxV - MinV,
    Count is OutW * OutH,
    catch(
        setup_call_cleanup(
            open(OutputPgm, write, Out, [encoding(octet), type(binary)]),
            (   format(Out, 'P5~n~d ~d~n255~n', [OutW, OutH]),
                write_u8_pixels(1, Count, Edges, MinV, Span, Out, 255, 0, 0, MinU8, MaxU8, PixelSum)
            ),
            close(Out)
        ),
        Error,
        (   format(user_error, 'Failed to write ~w: ~w~n', [OutputPgm, Error]),
            halt(1)
        )
    ).

write_u8_pixels(Idx, Count, _, _, _, _, MinU8, MaxU8, Sum, MinU8, MaxU8, Sum) :-
    Idx > Count,
    !.
write_u8_pixels(Idx, Count, Edges, MinV, Span, Out, Min0, Max0, Sum0, MinU8, MaxU8, Sum) :-
    arg(Idx, Edges, Mag),
    (   Span < 1.0e-12
    ->  U8 = 0
    ;   Raw is floor((Mag - MinV) * 255.0 / Span + 0.5),
        U8 is max(0, min(255, Raw))
    ),
    put_byte(Out, U8),
    Min1 is min(Min0, U8),
    Max1 is max(Max0, U8),
    Sum1 is Sum0 + U8,
    Idx1 is Idx + 1,
    write_u8_pixels(Idx1, Count, Edges, MinV, Span, Out, Min1, Max1, Sum1, MinU8, MaxU8, Sum).
