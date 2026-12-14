items: [int] = [10, 20, 30, 40, 50]
middle: [int] = items[1:4]
total: int = sum(middle)

assert middle == [20, 30, 40]
assert total == 90
