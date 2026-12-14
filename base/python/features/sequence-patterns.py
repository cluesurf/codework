def ends_sum(xs: list[int]) -> int:
    match xs:
        case [first, *_, last]:
            return first + last
        case [only]:
            return only
        case []:
            return 0


print(ends_sum([10, 20, 30, 5]))
print(ends_sum([9]))
print(ends_sum([]))
