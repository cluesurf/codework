% Module qualification isolates identical predicate names cleanly.
csv:format_fields(Items, Output) :-
    atomics_to_string(Items, ",", Output).

tsv:format_fields(Items, Output) :-
    atomics_to_string(Items, "\t", Output).

main :-
    csv:format_fields(["a", "b"], Csv),
    tsv:format_fields(["a", "b"], Tsv),
    Csv == "a,b",
    Tsv == "a\tb",
    format('csv=~q tsv=~q~n', [Csv, Tsv]).
