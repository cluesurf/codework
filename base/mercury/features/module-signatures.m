:- module module_signatures.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.
:- use_module counter.

:- module counter.
:- interface.
:- type counter.
:- func zero = counter.
:- func inc(counter) = counter.
:- func value(counter) = int.

:- implementation.
:- import_module int.

:- type counter ---> counter(int).
zero = counter(0).
inc(counter(Count)) = counter(Count + 1).
value(counter(Count)) = Count.

% Private helper hidden behind the interface; callers cannot invoke counter.reset.
:- func reset(counter) = counter.
reset(_) = counter(0).
:- end_module counter.

main(!IO) :-
    Count = counter.value(counter.inc(counter.zero)),
    io.format("count = %d\n", [i(Count)], !IO).
:- end_module module_signatures.
