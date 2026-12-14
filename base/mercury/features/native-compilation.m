% Compile directly to a standalone native executable:
%   mmc --make --grade hlc.gc native_compilation
%   ./native_compilation
:- module native_compilation.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.

main(!IO) :-
    io.write_string("Hello, Ada!\n", !IO).
