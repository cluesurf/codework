from dataclasses import dataclass, replace


@dataclass(frozen=True)
class Point:
    x: int
    y: int


first = Point(3, 4)
second = Point(3, 4)
moved = replace(first, y=9)
print(first == second, hash(first) == hash(second))
print(moved)
