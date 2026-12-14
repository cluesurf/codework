ordered := interface:
    SortKey() : int

ordered_int := class(ordered):
    Value : int
    SortKey<override>() : int = Value

ordered_word := class(ordered):
    Text : string
    Rank : int
    SortKey<override>() : int = Rank

token := class:
    Tag : string

Largest(First : t, Second : t where t : subtype(ordered)) : t =
    if (First.SortKey() >= Second.SortKey()) then First else Second

RunBoundedParameters() : tuple(int, string) =
    MaxNum := Largest(ordered_int{Value := 7}, ordered_int{Value := 12})
    MaxWord := Largest(ordered_word{Text := "apple", Rank := 1}, ordered_word{Text := "pear", Rank := 16})
    # Largest(token{Tag := "a"}, token{Tag := "b"}) fails constraint subtype(ordered).
    (MaxNum.Value, MaxWord.Text)
