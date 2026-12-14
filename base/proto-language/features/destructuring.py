from dataclasses import dataclass


@dataclass(frozen=True)
class Point:
    x: int
    y: int


match Point(3, 4):
    case Point(x, y):
        point_x, point_y = x, y

name, score = ("Ada", 42)
assert (point_x, point_y) == (3, 4)
assert (name, score) == ("Ada", 42)
print(point_x, point_y, name, score)
