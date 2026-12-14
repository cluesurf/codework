% Compile the C foreign library binding libc abs(int) with:
%   swipl-ld -shared -o c_abs c_abs.c
% where c_abs.c registers PL_register_foreign("c_abs", 2, pl_c_abs, 0).
:- module(foreign_function_declarations, [load_c_abs/0, demo/2]).

load_c_abs :-
    use_foreign_library(foreign(c_abs)).

demo(AbsNegative, AbsPositive) :-
    load_c_abs,
    c_abs(-42, AbsNegative),
    c_abs(17, AbsPositive).
