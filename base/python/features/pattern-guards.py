def compare_pair(pair: tuple[int, int]) -> str:
    match pair:
        case (x, y) if x == y:
            return "equal"
        case (x, y) if x > y:
            return "greater"
        case _:
            return "less"


print(compare_pair((3, 3)))
print(compare_pair((5, 2)))
print(compare_pair((1, 4)))
