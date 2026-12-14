:- use_module(library(readutil)).

main :-
    current_prolog_flag(argv, Argv),
    parse_args(Argv, InputFile),
    read_matrix_file(InputFile, N, A, B),
    multiply_matrices(N, A, B, C),
    summarize_matrix(N, C, Trace, Sum, C00, CMid, CLast),
    format('size ~d~ntrace ~6f~nsum ~6f~ncorners ~6f ~6f ~6f~n',
           [N, Trace, Sum, C00, CMid, CLast]),
    halt(0).

parse_args([InputFile | _], InputFile) :- !.
parse_args(_, _) :-
    format(user_error, 'Usage: main.pl <input_file>~n', []),
    halt(1).

read_matrix_file(File, N, A, B) :-
    catch(
        read_file_to_string(File, Content, [encoding(utf8)]),
        Error,
        (   format(user_error, 'Failed to read ~w: ~w~n', [File, Error]),
            halt(1)
        )
    ),
    split_string(Content, " \t\r\n", " \t\r\n", Tokens),
    (   Tokens = [NTok | Rest],
        catch(number_string(N, NTok), _, fail),
        integer(N),
        N >= 1
    ->  true
    ;   format(user_error, 'Invalid matrix dimension~n', []),
        halt(1)
    ),
    Count is N * N,
    functor(A, mat, Count),
    functor(B, mat, Count),
    fill_matrix(1, Count, Rest, A, RestB),
    fill_matrix(1, Count, RestB, B, _).

fill_matrix(Idx, Count, Tokens, _, Tokens) :-
    Idx > Count,
    !.
fill_matrix(Idx, Count, [Tok | Rest], Mat, Rem) :-
    !,
    number_string(Num, Tok),
    Val is float(Num),
    nb_setarg(Idx, Mat, Val),
    Idx1 is Idx + 1,
    fill_matrix(Idx1, Count, Rest, Mat, Rem).
fill_matrix(_, _, [], _, _) :-
    format(user_error, 'Unexpected end of matrix input~n', []),
    halt(1).

multiply_matrices(N, A, B, C) :-
    Count is N * N,
    functor(C, mat, Count),
    multiply_rows(0, N, A, B, C).

multiply_rows(I, N, _, _, _) :-
    I >= N,
    !.
multiply_rows(I, N, A, B, C) :-
    IRow is I * N,
    multiply_cols(0, N, IRow, A, B, C),
    I1 is I + 1,
    multiply_rows(I1, N, A, B, C).

multiply_cols(J, N, _, _, _, _) :-
    J >= N,
    !.
multiply_cols(J, N, IRow, A, B, C) :-
    dot_product(0, N, IRow, J, A, B, 0.0, Acc),
    CIdx is IRow + J + 1,
    nb_setarg(CIdx, C, Acc),
    J1 is J + 1,
    multiply_cols(J1, N, IRow, A, B, C).

dot_product(K, N, _, _, _, _, Acc, Acc) :-
    K >= N,
    !.
dot_product(K, N, IRow, J, A, B, Acc0, Acc) :-
    AIdx is IRow + K + 1,
    BIdx is K * N + J + 1,
    arg(AIdx, A, AV),
    arg(BIdx, B, BV),
    Acc1 is Acc0 + AV * BV,
    K1 is K + 1,
    dot_product(K1, N, IRow, J, A, B, Acc1, Acc).

summarize_matrix(N, C, Trace, Sum, C00, CMid, CLast) :-
    Count is N * N,
    sum_trace(0, N, C, 0.0, RawTrace),
    sum_all(1, Count, C, 0.0, RawSum),
    Mid is N // 2,
    MidIdx is Mid * N + Mid + 1,
    arg(1, C, RawC00),
    arg(MidIdx, C, RawCMid),
    arg(Count, C, RawCLast),
    normalize_zero(RawTrace, Trace),
    normalize_zero(RawSum, Sum),
    normalize_zero(RawC00, C00),
    normalize_zero(RawCMid, CMid),
    normalize_zero(RawCLast, CLast).

sum_trace(I, N, _, Acc, Acc) :-
    I >= N,
    !.
sum_trace(I, N, C, Acc0, Acc) :-
    Idx is I * N + I + 1,
    arg(Idx, C, Val),
    Acc1 is Acc0 + Val,
    I1 is I + 1,
    sum_trace(I1, N, C, Acc1, Acc).

sum_all(Idx, Count, _, Acc, Acc) :-
    Idx > Count,
    !.
sum_all(Idx, Count, C, Acc0, Acc) :-
    arg(Idx, C, Val),
    Acc1 is Acc0 + Val,
    Idx1 is Idx + 1,
    sum_all(Idx1, Count, C, Acc1, Acc).

normalize_zero(X, 0.0) :-
    abs(X) < 1.0e-12,
    !.
normalize_zero(X, X).
