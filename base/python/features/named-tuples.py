from typing import NamedTuple


class Point(NamedTuple):
    x: int
    y: int


point = Point(x=3, y=4)
total = point.x + point[1]

assert point.x == 3 and point[1] == 4
print(point.x, point[1], total)
