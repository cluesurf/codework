% Execute this module inside SWI-Prolog's official WebAssembly build (swipl-wasm):
%   const swipl = await SWIPL();
%   swipl.prolog.consult("webassembly-target.pl");
%   swipl.prolog.query("add(20, 22, Sum)").once().Sum; // 42
:- module(wasm_math, [add/3, main/0]).

add(A, B, Sum) :-
    Sum is A + B.

main :-
    add(20, 22, Sum),
    Sum =:= 42,
    format('sum = ~d~n', [Sum]).
