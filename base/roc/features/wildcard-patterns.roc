module [middle]

middle : (a, b, c) -> b
middle = |triple|
    when triple is
        (_, y, _) -> y

expect middle((1, 42, 9)) == 42
expect middle(("a", "b", "c")) == "b"
