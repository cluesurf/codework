from collections import namedtuple

Point = namedtuple("Point", ["x", "y"])

x, y = Point(3, 4)
name, score = ("Ada", 42)

assert (x, y) == (3, 4)
assert (name, score) == ("Ada", 42)
print(f"{name}: ({x}, {y}) -> {score}")
