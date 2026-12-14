greeting("Hello, \"world\"\n").

main :-
    greeting(Text),
    string_length(Text, Length),
    string_codes(Text, Codes),
    last(Codes, LastCode),
    Length =:= 15,
    LastCode =:= 10,
    format('length=~d ends_with_lf=true~n~s', [Length, Text]).
