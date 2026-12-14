% Profile hotspots with Mercury's integrated time/deep profiler:
%   mmc --make --profile-time integrated_profiler_and_tracer
%   ./integrated_profiler_and_tracer
%   mprof
:- module integrated_profiler_and_tracer.
:- interface.
:- import_module io.

:- func fib(int) = int.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

fib(N) =
    ( if N =< 1 then
        N
    else
        fib(N - 1) + fib(N - 2)
    ).

main(!IO) :-
    io.format("fib(30) = %d\n", [i(fib(30))], !IO).
