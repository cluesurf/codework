def second_value(pair):
    _, value = pair
    return value

print(second_value((10, 42)))          # 42
print(second_value(("skip", "keep")))  # keep
