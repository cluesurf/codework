% Mercury.options:
%   MCFLAGS-greet_cli = --optimize-space --warn-unused-imports
% Build native executable with Mercury's integrated build system:
%   mmc --make greet_cli
:- module greet_cli.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.

main(!IO) :-
    io.write_string("Hello from greet-cli!\n", !IO).
