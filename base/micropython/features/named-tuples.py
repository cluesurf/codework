from collections import namedtuple

Point = namedtuple("Point", ("x", "y"))

point = Point(3, 4)
total = point.x + point[1]

assert point.x == 3 and point[1] == 4
print(point.x, point[1], total)
