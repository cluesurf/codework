def second_value[First, Second](pair: tuple[First, Second]) -> Second:
    _, kept = pair
    return kept


assert second_value((10, 42)) == 42
assert second_value(("skip", "keep")) == "keep"
print(second_value((10, 42)), second_value(("skip", "keep")))
