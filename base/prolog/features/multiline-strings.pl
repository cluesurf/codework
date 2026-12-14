address("Line 1
Line 2").

main :-
    address(Text),
    split_string(Text, "\n", "", Lines),
    Lines == ["Line 1", "Line 2"],
    length(Lines, Count),
    Count =:= 2,
    format('lines = ~d~n', [Count]).
