:- use_module(library(readutil)).

run_expression_evaluator(InputFile) :-
    catch(
        read_file_to_string(InputFile, Content, [encoding(utf8)]),
        Error,
        (   format(user_error, 'Failed to read ~w: ~w~n', [InputFile, Error]),
            halt(1)
        )
    ),
    split_string(Content, "\n", "\r", Lines),
    process_lines(Lines).

process_lines([]).
process_lines([RawLine | Rest]) :-
    string_codes(RawLine, Codes),
    trim_ws(Codes, Trimmed),
    (   Trimmed = []
    ->  true
    ;   Trimmed = [0'# | _]
    ->  true
    ;   eval_line(Trimmed)
    ),
    process_lines(Rest).

eval_line(Codes) :-
    tokenize(Codes, Tokens),
    catch(
        (   parse_program(Tokens, Expr),
            eval_expr(Expr, [], Val),
            (   abs(Val) < 1.0e-12
            ->  Norm = 0.0
            ;   Norm = Val
            ),
            format('ok ~6f~n', [Norm])
        ),
        Exception,
        handle_eval_exception(Exception)
    ).

handle_eval_exception(eval_err(Kind)) :- !,
    format('error ~w~n', [Kind]).
handle_eval_exception(error(evaluation_error(_), _)) :- !,
    format('error division_by_zero~n', []).
handle_eval_exception(error(_, _)) :- !,
    format('error syntax_error~n', []).
handle_eval_exception(_) :-
    format('error syntax_error~n', []).

trim_ws([], []).
trim_ws([C | Rest], Out) :-
    is_ws(C),
    !,
    trim_ws(Rest, Out).
trim_ws(Codes, Trimmed) :-
    reverse(Codes, Rev),
    strip_leading_ws(Rev, RevTrimmed),
    reverse(RevTrimmed, Trimmed).

strip_leading_ws([C | Rest], Out) :-
    is_ws(C),
    !,
    strip_leading_ws(Rest, Out).
strip_leading_ws(Codes, Codes).

is_ws(32).
is_ws(9).
is_ws(10).
is_ws(13).
is_ws(11).
is_ws(12).

tokenize([], []).
tokenize([C | Rest], Tokens) :-
    is_ws(C),
    !,
    tokenize(Rest, Tokens).
tokenize([0'( | Rest], [lparen | Tokens]) :-
    !,
    tokenize(Rest, Tokens).
tokenize([0') | Rest], [rparen | Tokens]) :-
    !,
    tokenize(Rest, Tokens).
tokenize(Codes, [tok(TokCodes) | Tokens]) :-
    read_token(Codes, TokCodes, Rest),
    tokenize(Rest, Tokens).

read_token([], [], []).
read_token([C | Rest], [], [C | Rest]) :-
    (is_ws(C) ; C =:= 0'( ; C =:= 0')),
    !.
read_token([C | Rest], [C | TokRest], Rem) :-
    read_token(Rest, TokRest, Rem).

parse_program(Tokens, Expr) :-
    parse_expr(Tokens, Expr, Rest),
    (   Rest = []
    ->  true
    ;   throw(eval_err(syntax_error))
    ).

parse_expr([], _, _) :-
    throw(eval_err(syntax_error)).
parse_expr([rparen | _], _, _) :-
    throw(eval_err(syntax_error)).
parse_expr([lparen | Rest], Expr, Rem) :-
    !,
    parse_list(Rest, Expr, Rem).
parse_expr([tok(TokCodes) | Rest], Expr, Rest) :-
    (   is_number_codes(TokCodes)
    ->  number_codes(Num, TokCodes),
        Val is float(Num),
        ensure_finite(Val),
        Expr = num(Val)
    ;   is_ident_codes(TokCodes)
    ->  atom_codes(Name, TokCodes),
        Expr = var(Name)
    ;   throw(eval_err(syntax_error))
    ).

parse_list([], _, _) :-
    throw(eval_err(syntax_error)).
parse_list([rparen | _], _, _) :-
    throw(eval_err(syntax_error)).
parse_list([tok(HeadCodes) | Rest], Expr, Rem) :-
    !,
    atom_codes(Head, HeadCodes),
    parse_form(Head, Rest, Expr, Rem).
parse_list(_, _, _) :-
    throw(eval_err(syntax_error)).

parse_form(let, [tok(NameCodes) | Rest], let(Name, ValExpr, BodyExpr), Rem) :-
    is_ident_codes(NameCodes),
    !,
    atom_codes(Name, NameCodes),
    parse_expr(Rest, ValExpr, Rest1),
    parse_expr(Rest1, BodyExpr, Rest2),
    expect_rparen(Rest2, Rem).
parse_form(let, _, _, _) :-
    !,
    throw(eval_err(syntax_error)).

parse_form(call, [tok(FnCodes) | Rest], call(FnName, Args), Rem) :-
    is_ident_codes(FnCodes),
    !,
    atom_codes(FnName, FnCodes),
    parse_expr_list(Rest, Args, Rem).
parse_form(call, _, _, _) :-
    !,
    throw(eval_err(syntax_error)).

parse_form(Op, Rest, Expr, Rem) :-
    memberchk(Op, [neg, '+', '-', '*', '/']),
    !,
    parse_expr_list(Rest, Args, Rem),
    (   Op == neg
    ->  (   Args = [Arg]
        ->  Expr = neg(Arg)
        ;   throw(eval_err(arity_mismatch))
        )
    ;   (   Args = [Left, Right]
        ->  Expr = bin(Op, Left, Right)
        ;   throw(eval_err(arity_mismatch))
        )
    ).

parse_form(_, _, _, _) :-
    throw(eval_err(syntax_error)).

parse_expr_list([], _, _) :-
    throw(eval_err(syntax_error)).
parse_expr_list([rparen | Rest], [], Rest) :-
    !.
parse_expr_list(Tokens, [Expr | More], Rem) :-
    parse_expr(Tokens, Expr, Rest1),
    parse_expr_list(Rest1, More, Rem).

expect_rparen([rparen | Rest], Rest) :- !.
expect_rparen(_, _) :-
    throw(eval_err(syntax_error)).

is_ident_codes([C | Rest]) :-
    is_ident_start(C),
    all_ident_cont(Rest).

is_ident_start(C) :-
    (C >= 65, C =< 90) ; (C >= 97, C =< 122) ; C =:= 95.

all_ident_cont([]).
all_ident_cont([C | Rest]) :-
    (is_ident_start(C) ; (C >= 48, C =< 57)),
    all_ident_cont(Rest).

is_number_codes([0'- | Rest]) :-
    !,
    Rest \= [],
    is_unsigned_num(Rest).
is_number_codes(Codes) :-
    Codes \= [],
    is_unsigned_num(Codes).

is_unsigned_num(Codes) :-
    take_digits(Codes, Digits, Rest),
    Digits \= [],
    (   Rest == []
    ->  true
    ;   Rest = [0'. | Frac],
        Frac \= [],
        all_digits(Frac)
    ).

take_digits([C | Rest], [C | DRest], Rem) :-
    C >= 48, C =< 57,
    !,
    take_digits(Rest, DRest, Rem).
take_digits(Rem, [], Rem).

all_digits([]).
all_digits([C | Rest]) :-
    C >= 48, C =< 57,
    all_digits(Rest).

eval_expr(num(V), _, V).
eval_expr(var(Name), Env, Val) :-
    (   memberchk(Name-Val, Env)
    ->  true
    ;   throw(eval_err(unbound_variable))
    ).
eval_expr(neg(E), Env, Out) :-
    eval_expr(E, Env, V),
    Out is -V,
    ensure_finite(Out).
eval_expr(bin(Op, LExpr, RExpr), Env, Out) :-
    eval_expr(LExpr, Env, L),
    eval_expr(RExpr, Env, R),
    eval_bin(Op, L, R, Out).
eval_expr(let(Name, ValExpr, BodyExpr), Env, Out) :-
    eval_expr(ValExpr, Env, Val),
    eval_expr(BodyExpr, [Name-Val | Env], Out).
eval_expr(call(FnName, ArgExprs), Env, Out) :-
    (   builtin_arity(FnName, ExpectedArity)
    ->  true
    ;   throw(eval_err(unknown_function))
    ),
    length(ArgExprs, ActualArity),
    (   ActualArity =:= ExpectedArity
    ->  true
    ;   throw(eval_err(arity_mismatch))
    ),
    eval_args(ArgExprs, Env, ArgVals),
    apply_builtin(FnName, ArgVals, Out).

eval_args([], _, []).
eval_args([E | Rest], Env, [V | Vals]) :-
    eval_expr(E, Env, V),
    eval_args(Rest, Env, Vals).

eval_bin('+', L, R, Out) :-
    safe_eval(Out is L + R).
eval_bin('-', L, R, Out) :-
    safe_eval(Out is L - R).
eval_bin('*', L, R, Out) :-
    safe_eval(Out is L * R).
eval_bin('/', L, R, Out) :-
    (   R =:= 0.0
    ->  throw(eval_err(division_by_zero))
    ;   safe_eval(Out is L / R)
    ).

builtin_arity(abs, 1).
builtin_arity(min, 2).
builtin_arity(max, 2).
builtin_arity(pow, 2).
builtin_arity(clamp, 3).

apply_builtin(abs, [X], Out) :-
    safe_eval(Out is abs(X)).
apply_builtin(min, [A, B], Out) :-
    safe_eval(Out is min(A, B)).
apply_builtin(max, [A, B], Out) :-
    safe_eval(Out is max(A, B)).
apply_builtin(pow, [A, B], Out) :-
    safe_eval(Out is A ** B).
apply_builtin(clamp, [X, Lo, Hi], Out) :-
    safe_eval(Out is min(max(X, Lo), Hi)).

safe_eval(Goal) :-
    catch(
        call(Goal),
        error(evaluation_error(_), _),
        throw(eval_err(division_by_zero))
    ),
    arg(1, Goal, Out),
    ensure_finite(Out).

ensure_finite(X) :-
    X =:= X,
    abs(X) =< 1.7976931348623157e308,
    !.
ensure_finite(_) :-
    throw(eval_err(division_by_zero)).
