def inspect(pair: tuple[int, int]) -> tuple[int, tuple[int, int]]:
    match pair:
        case (x, y) as whole:
            return (x + y, whole)


print(inspect((3, 7)))
print(inspect((0, 5)))
