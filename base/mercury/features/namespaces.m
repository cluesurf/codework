:- module namespaces.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.
:- use_module csv, tsv.

:- module csv.
:- interface.
:- import_module list.
:- func format(list(string)) = string.
:- implementation.
:- import_module string.
format(Items) = string.join_list(",", Items).
:- end_module csv.

:- module tsv.
:- interface.
:- import_module list.
:- func format(list(string)) = string.
:- implementation.
:- import_module string.
format(Items) = string.join_list("\t", Items).
:- end_module tsv.

main(!IO) :-
    Items = ["a", "b"],
    io.write_string(csv.format(Items) ++ "\n", !IO),
    io.write_string(tsv.format(Items) ++ "\n", !IO).
:- end_module namespaces.
