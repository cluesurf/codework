module [Ord, OrderedInt, OrderedText, largest]

Ord implements
    compare : a, a -> [LT, EQ, GT] where a implements Ord

compare_int : OrderedInt, OrderedInt -> [LT, EQ, GT]
compare_int = |@OrderedInt(a), @OrderedInt(b)| Num.compare(a, b)

OrderedInt := I64 implements [Eq, Ord { compare: compare_int }]

compare_bytes : List U8, List U8 -> [LT, EQ, GT]
compare_bytes = |left, right|
    when (left, right) is
        ([], []) -> EQ
        ([], _) -> LT
        (_, []) -> GT
        ([a, .. as tail_a], [b, .. as tail_b]) ->
            if a == b then compare_bytes(tail_a, tail_b) else Num.compare(a, b)

compare_text : OrderedText, OrderedText -> [LT, EQ, GT]
compare_text = |@OrderedText(a), @OrderedText(b)|
    compare_bytes(Str.to_utf8(a), Str.to_utf8(b))

OrderedText := Str implements [Eq, Ord { compare: compare_text }]

largest : a, a -> a where a implements Ord
largest = |first, second|
    when compare(first, second) is
        LT -> second
        EQ | GT -> first

expect largest(@OrderedInt(7), @OrderedInt(12)) == @OrderedInt(12)
expect largest(@OrderedText("apple"), @OrderedText("pear")) == @OrderedText("pear")
