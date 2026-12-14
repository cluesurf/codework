badge("\u03BB \U0001F680").

scalar_values(Text, Codes) :-
    string_codes(Text, Codes).

main :-
    badge(Badge),
    scalar_values(Badge, Codes),
    Codes == [0x03BB, 0x0020, 0x1F680],
    format('~s -> ~w~n', [Badge, Codes]).
