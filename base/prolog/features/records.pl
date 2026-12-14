:- use_module(library(record)).

:- record book(title:string, pages:integer).

book_summary(Book, Summary) :-
    book_title(Book, Title),
    book_pages(Book, Pages),
    format(string(Summary), '~s (~d pages)', [Title, Pages]).

main :-
    make_book([title("SICP"), pages(657)], Book),
    book_summary(Book, Summary),
    Summary == "SICP (657 pages)",
    writeln(Summary).
