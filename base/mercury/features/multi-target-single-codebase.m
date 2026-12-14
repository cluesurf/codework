% Compile the same shared module across native C, JVM, and .NET targets:
%   mmc --make --grade hlc.gc multi_target_single_codebase
%   mmc --make --grade java multi_target_single_codebase
%   mmc --make --grade csharp multi_target_single_codebase
:- module multi_target_single_codebase.
:- interface.
:- import_module io.

:- func greet(string) = string.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module string.

greet(Name) = "Hello, " ++ Name ++ "!".

main(!IO) :-
    io.write_string(greet("Ada") ++ "\n", !IO).
