% Transpile typed Mercury into readable C or Java source code:
%   mmc --grade hlc.gc --target-code-only source_to_source_transpilation.m
%   mmc --grade java --target-code-only source_to_source_transpilation.m
:- module source_to_source_transpilation.
:- interface.
:- import_module io.

:- func greet(string) = string.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module string.

greet(Name) = "Hello, " ++ Name ++ "!".

main(!IO) :-
    io.write_string(greet("Ada") ++ "\n", !IO).
