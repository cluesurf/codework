:- module records.
:- interface.
:- import_module io.

:- type book
    --->    book(
                title :: string,
                pages :: int
            ).

:- func summary(book) = string.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

summary(Book) =
    string.format("%s (%d pages)", [s(Book ^ title), i(Book ^ pages)]).

main(!IO) :-
    Book = book("SICP", 657),
    io.write_string(summary(Book) ++ "\n", !IO).
