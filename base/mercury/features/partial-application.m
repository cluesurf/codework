:- module partial_application.
:- interface.
:- import_module io.

:- func format_tag(string, string) = string.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module string.

format_tag(Prefix, Text) = Prefix ++ Text.

main(!IO) :-
    InfoLog = format_tag("[info] "),
    io.write_string(InfoLog("ready") ++ "\n", !IO).
