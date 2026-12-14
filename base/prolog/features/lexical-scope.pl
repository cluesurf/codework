:- use_module(library(yall)).

% Prolog variables are clause-local; explicit closure capture via library(yall)
% preserves lexical bindings independently of a caller's own variables.
make_add_base(Closure) :-
    Base = 10,
    Closure = {Base}/[Value, Result]>>(Result is Value + Base).

invoke_with_local_shadow(Closure, CallerBase, Result) :-
    CallerBase = 100,
    call(Closure, 5, Result).

main :-
    make_add_base(AddBase),
    invoke_with_local_shadow(AddBase, CallerBase, Result),
    CallerBase =:= 100,
    Result =:= 15,
    format('caller_base=~d result=~d~n', [CallerBase, Result]).
