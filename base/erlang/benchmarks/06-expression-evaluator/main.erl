#!/usr/bin/env escript
%% -*- erlang -*-
-mode(compile).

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
                                    case parse_line(Line) of
                                        {ok, Expr} ->
                                            case eval_expr(Expr, #{}) of
                                                {ok, Value} ->
                                                    io:format("ok ~s~n", [format_fixed6(Value)]);
                                                {error, Err} ->
                                                    io:format("error ~s~n", [error_tag(Err)])
                                            end;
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
    io:format(standard_error, "Usage: main.erl <input_file>~n", []),
    halt(1).

is_ws(Byte) ->
    Byte =:= 32 orelse Byte =:= 9 orelse Byte =:= 10 orelse
        Byte =:= 13 orelse Byte =:= 11 orelse Byte =:= 12.

is_alpha_or_underscore(Byte) ->
    (Byte >= $A andalso Byte =< $Z) orelse
        (Byte >= $a andalso Byte =< $z) orelse
        Byte =:= $_.

is_digit(Byte) ->
    Byte >= $0 andalso Byte =< $9.

tokenize(<<Byte, Rest/binary>>, Current, Acc) ->
    case is_ws(Byte) of
        true ->
            case Current of
                [] -> tokenize(Rest, [], Acc);
                _ -> tokenize(Rest, [], [token_from_rev(Current) | Acc])
            end;
        false ->
            case Byte =:= $( orelse Byte =:= $) of
                true ->
                    Paren = case Byte =:= $( of
                        true -> <<"(">>;
                        false -> <<")">>
                    end,
                    case Current of
                        [] -> tokenize(Rest, [], [Paren | Acc]);
                        _ -> tokenize(Rest, [], [Paren, token_from_rev(Current) | Acc])
                    end;
                false ->
                    tokenize(Rest, [Byte | Current], Acc)
            end
    end;
tokenize(<<>>, [], Acc) ->
    lists:reverse(Acc);
tokenize(<<>>, Current, Acc) ->
    lists:reverse([token_from_rev(Current) | Acc]).

token_from_rev(Bytes) ->
    list_to_binary(lists:reverse(Bytes)).

is_identifier(<<First, Rest/binary>>) ->
    is_alpha_or_underscore(First) andalso is_ident_rest(Rest);
is_identifier(_) ->
    false.

is_ident_rest(<<Byte, Rest/binary>>) ->
    (is_alpha_or_underscore(Byte) orelse is_digit(Byte)) andalso is_ident_rest(Rest);
is_ident_rest(<<>>) ->
    true.

is_number_literal(<<"-", Rest/binary>>) ->
    check_int_digits(Rest, false);
is_number_literal(Bytes) ->
    check_int_digits(Bytes, false).

check_int_digits(<<Byte, Rest/binary>>, SeenDigit) ->
    case is_digit(Byte) of
        true ->
            check_int_digits(Rest, true);
        false ->
            case Byte =:= $. andalso SeenDigit of
                true -> check_frac_digits(Rest, false);
                false -> false
            end
    end;
check_int_digits(<<>>, SeenDigit) ->
    SeenDigit.

check_frac_digits(<<Byte, Rest/binary>>, _SeenDigit) ->
    case is_digit(Byte) of
        true -> check_frac_digits(Rest, true);
        false -> false
    end;
check_frac_digits(<<>>, SeenDigit) ->
    SeenDigit.

parse_number(Token) ->
    try
        case binary:match(Token, <<".">>) of
            nomatch -> {ok, float(binary_to_integer(Token))};
            _ -> {ok, binary_to_float(Token)}
        end
    catch
        error:badarg -> {error, syntax_error}
    end.

parse_line(Line) ->
    Tokens = tokenize(Line, [], []),
    case parse_expr(Tokens) of
        {ok, Expr, []} -> {ok, Expr};
        {ok, _Expr, _Trailing} -> {error, syntax_error};
        {error, _} = Err -> Err
    end.

parse_expr([]) ->
    {error, syntax_error};
parse_expr([<<")">> | _]) ->
    {error, syntax_error};
parse_expr([<<"(">> | Rest]) ->
    parse_list_expr(Rest);
parse_expr([Atom | Rest]) ->
    case is_number_literal(Atom) of
        true ->
            case parse_number(Atom) of
                {ok, Value} -> {ok, {number, Value}, Rest};
                Err -> Err
            end;
        false ->
            case is_identifier(Atom) of
                true -> {ok, {var, Atom}, Rest};
                false -> {error, syntax_error}
            end
    end.

parse_arg_list([], _Acc) ->
    {error, syntax_error};
parse_arg_list([<<")">> | Rest], Acc) ->
    {ok, lists:reverse(Acc), Rest};
parse_arg_list(Tokens, Acc) ->
    case parse_expr(Tokens) of
        {ok, Arg, AfterArg} -> parse_arg_list(AfterArg, [Arg | Acc]);
        Err -> Err
    end.

parse_list_expr([]) ->
    {error, syntax_error};
parse_list_expr([<<")">> | _]) ->
    {error, syntax_error};
parse_list_expr([<<"let">>, Name | AfterName]) ->
    case is_identifier(Name) of
        false ->
            {error, syntax_error};
        true ->
            case parse_expr(AfterName) of
                {ok, ValueExpr, AfterValue} ->
                    case parse_expr(AfterValue) of
                        {ok, BodyExpr, [<<")">> | Rest]} ->
                            {ok, {let_expr, Name, ValueExpr, BodyExpr}, Rest};
                        {ok, _BodyExpr, _} ->
                            {error, syntax_error};
                        Err ->
                            Err
                    end;
                Err ->
                    Err
            end
    end;
parse_list_expr([<<"let">> | _]) ->
    {error, syntax_error};
parse_list_expr([<<"call">>, Name | AfterName]) ->
    case is_identifier(Name) of
        false ->
            {error, syntax_error};
        true ->
            case parse_arg_list(AfterName, []) of
                {ok, Args, Rest} -> {ok, {call, Name, Args}, Rest};
                Err -> Err
            end
    end;
parse_list_expr([<<"call">> | _]) ->
    {error, syntax_error};
parse_list_expr([<<"neg">> | AfterHead]) ->
    case parse_arg_list(AfterHead, []) of
        {ok, [Single], Rest} -> {ok, {neg, Single}, Rest};
        {ok, _Args, _Rest} -> {error, arity_mismatch};
        Err -> Err
    end;
parse_list_expr([Op | AfterHead])
  when Op =:= <<"+">>; Op =:= <<"-">>; Op =:= <<"*">>; Op =:= <<"/">> ->
    case parse_arg_list(AfterHead, []) of
        {ok, [Left, Right], Rest} -> {ok, {bin, Op, Left, Right}, Rest};
        {ok, _Args, _Rest} -> {error, arity_mismatch};
        Err -> Err
    end;
parse_list_expr(_) ->
    {error, syntax_error}.

builtin_arity(<<"abs">>) -> {ok, 1};
builtin_arity(<<"min">>) -> {ok, 2};
builtin_arity(<<"max">>) -> {ok, 2};
builtin_arity(<<"pow">>) -> {ok, 2};
builtin_arity(<<"clamp">>) -> {ok, 3};
builtin_arity(_) -> {error, unknown_function}.

eval_expr({number, Value}, _Env) ->
    {ok, Value};
eval_expr({var, Name}, Env) ->
    case maps:find(Name, Env) of
        {ok, Value} -> {ok, Value};
        error -> {error, unbound_variable}
    end;
eval_expr({neg, Inner}, Env) ->
    case eval_expr(Inner, Env) of
        {ok, Value} -> {ok, -Value};
        Err -> Err
    end;
eval_expr({bin, Op, LeftExpr, RightExpr}, Env) ->
    case eval_expr(LeftExpr, Env) of
        {ok, Left} ->
            case eval_expr(RightExpr, Env) of
                {ok, Right} ->
                    try
                        case Op of
                            <<"+">> -> {ok, Left + Right};
                            <<"-">> -> {ok, Left - Right};
                            <<"*">> -> {ok, Left * Right};
                            <<"/">> ->
                                case Right == 0.0 of
                                    true -> {error, division_by_zero};
                                    false -> {ok, Left / Right}
                                end
                        end
                    catch
                        error:badarith -> {error, division_by_zero}
                    end;
                Err ->
                    Err
            end;
        Err ->
            Err
    end;
eval_expr({let_expr, Name, ValueExpr, BodyExpr}, Env) ->
    case eval_expr(ValueExpr, Env) of
        {ok, Value} -> eval_expr(BodyExpr, maps:put(Name, Value, Env));
        Err -> Err
    end;
eval_expr({call, Name, Args}, Env) ->
    case builtin_arity(Name) of
        {ok, ExpectedArity} ->
            case length(Args) =:= ExpectedArity of
                false ->
                    {error, arity_mismatch};
                true ->
                    case eval_list(Args, Env, []) of
                        {ok, Values} ->
                            try
                                case {Name, Values} of
                                    {<<"abs">>, [X]} -> {ok, abs(X)};
                                    {<<"min">>, [A, B]} -> {ok, min(A, B)};
                                    {<<"max">>, [A, B]} -> {ok, max(A, B)};
                                    {<<"pow">>, [A, B]} -> {ok, math:pow(A, B)};
                                    {<<"clamp">>, [X, Lo, Hi]} -> {ok, min(max(X, Lo), Hi)}
                                end
                            catch
                                error:badarith -> {error, division_by_zero}
                            end;
                        Err ->
                            Err
                    end
            end;
        Err ->
            Err
    end.

eval_list([], _Env, Acc) ->
    {ok, lists:reverse(Acc)};
eval_list([Head | Tail], Env, Acc) ->
    case eval_expr(Head, Env) of
        {ok, Value} -> eval_list(Tail, Env, [Value | Acc]);
        Err -> Err
    end.

error_tag(syntax_error) -> <<"syntax_error">>;
error_tag(unbound_variable) -> <<"unbound_variable">>;
error_tag(unknown_function) -> <<"unknown_function">>;
error_tag(arity_mismatch) -> <<"arity_mismatch">>;
error_tag(division_by_zero) -> <<"division_by_zero">>.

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
