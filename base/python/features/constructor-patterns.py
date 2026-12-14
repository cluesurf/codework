from dataclasses import dataclass
import math


@dataclass(frozen=True)
class Circle:
    radius: float


@dataclass(frozen=True)
class Rect:
    width: float
    height: float


type Shape = Circle | Rect


def area(shape: Shape) -> float:
    match shape:
        case Circle(radius):
            return math.pi * radius * radius
        case Rect(width, height):
            return width * height


print(area(Rect(3, 4)))
print(round(area(Circle(2)), 3))
