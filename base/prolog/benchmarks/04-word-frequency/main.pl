:- use_module(library(assoc)).

main :-
    current_prolog_flag(argv, Argv),
    parse_args(Argv, InputFile, TopN),
    read_file_bytes(InputFile, Bytes),
    empty_assoc(EmptyCounts),
    scan_bytes(Bytes, [], EmptyCounts, 0, CountsAssoc, TotalWords),
    assoc_to_list(CountsAssoc, Pairs),
    length(Pairs, UniqueWords),
    map_for_sort(Pairs, Sortable),
    msort(Sortable, Sorted),
    print_top(Sorted, TopN),
    format('total ~d unique ~d~n', [TotalWords, UniqueWords]),
    halt(0).

parse_args([InputFile], InputFile, 10) :- !.
parse_args([InputFile, TopAtom | _], InputFile, TopN) :-
    (   catch(atom_number(TopAtom, TopN), _, fail),
        integer(TopN),
        TopN >= 0
    ->  true
    ;   format(user_error, 'Invalid top_n: ~w~n', [TopAtom]),
        halt(1)
    ).
parse_args(_, _, _) :-
    format(user_error, 'Usage: main.pl <input_file> [top_n]~n', []),
    halt(1).

read_file_bytes(File, Bytes) :-
    catch(
        setup_call_cleanup(
            open(File, read, Stream, [encoding(octet), type(binary)]),
            read_string(Stream, _, Raw),
            close(Stream)
        ),
        Error,
        (   format(user_error, 'Failed to read ~w: ~w~n', [File, Error]),
            halt(1)
        )
    ),
    string_codes(Raw, Bytes).

scan_bytes([], RevWord, Counts, Total, FinalCounts, FinalTotal) :-
    flush_word(RevWord, Counts, Total, FinalCounts, FinalTotal).
scan_bytes([B | Rest], RevWord, Counts, Total, FinalCounts, FinalTotal) :-
    (   B >= 65, B =< 90
    ->  Lower is B + 32,
        scan_bytes(Rest, [Lower | RevWord], Counts, Total, FinalCounts, FinalTotal)
    ;   B >= 97, B =< 122
    ->  scan_bytes(Rest, [B | RevWord], Counts, Total, FinalCounts, FinalTotal)
    ;   flush_word(RevWord, Counts, Total, Counts1, Total1),
        scan_bytes(Rest, [], Counts1, Total1, FinalCounts, FinalTotal)
    ).

flush_word([], Counts, Total, Counts, Total) :- !.
flush_word(RevWord, Counts0, Total0, Counts1, Total1) :-
    reverse(RevWord, Codes),
    atom_codes(Word, Codes),
    (   get_assoc(Word, Counts0, OldCount)
    ->  NewCount is OldCount + 1
    ;   NewCount = 1
    ),
    put_assoc(Word, Counts0, NewCount, Counts1),
    Total1 is Total0 + 1.

map_for_sort([], []).
map_for_sort([Word-Count | Rest], [entry(NegCount, Word) | RestOut]) :-
    NegCount is -Count,
    map_for_sort(Rest, RestOut).

print_top(_, 0) :- !.
print_top([], _) :- !.
print_top([entry(NegCount, Word) | Rest], Remaining) :-
    Count is -NegCount,
    format('~w ~d~n', [Word, Count]),
    Remaining1 is Remaining - 1,
    print_top(Rest, Remaining1).
