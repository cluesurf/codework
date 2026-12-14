-module(records).
-export([summary/1, demo/0]).

-record(book, {
    title :: string(),
    pages :: pos_integer()
}).

summary(#book{title = Title, pages = Pages}) ->
    Title ++ " (" ++ integer_to_list(Pages) ++ " pages)".

demo() ->
    Book = #book{title = "SICP", pages = 657},
    summary(Book).
