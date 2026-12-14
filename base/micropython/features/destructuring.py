from collections import namedtuple

Point = namedtuple("Point", ("x", "y"))

x, y = Point(3, 4)
name, score = ("Ada", 42)

print(x, y)
print(name, score)
