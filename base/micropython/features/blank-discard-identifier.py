def second_value(pair):
    _, second = pair
    return second


print(second_value((10, 42)))
print(second_value(("skip", "keep")))
