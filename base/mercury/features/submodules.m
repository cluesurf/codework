:- module math.
:- interface.

:- func square(int) = int.

:- module test.
:- interface.
:- import_module io.
:- pred main(io::di, io::uo) is det.
:- implementation.
:- import_module list, string.

main(!IO) :-
    Result = square(5),
    ( if Result = 25 then
        io.format("math.test passed: square(5) = %d\n", [i(Result)], !IO)
    else
        io.write_string("math.test failed\n", !IO)
    ).
:- end_module test.

:- implementation.
:- import_module int.

square(X) = X * X.
:- end_module math.
