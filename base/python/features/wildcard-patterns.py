def middle[T](triple: tuple[object, T, object]) -> T:
    match triple:
        case (_, y, _):
            return y
    raise ValueError("expected a 3-tuple")


print(middle((1, 42, 9)))
print(middle(("a", "b", "c")))
