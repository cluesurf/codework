from dataclasses import dataclass
import math


@dataclass(frozen=True)
class Circle:
    radius: float


@dataclass(frozen=True)
class Rectangle:
    width: float
    height: float


type Shape = Circle | Rectangle


def area(shape: Shape) -> float:
    match shape:
        case Circle(radius):
            return math.pi * radius * radius
        case Rectangle(width, height):
            return width * height


print(round(area(Circle(2.0)), 5), area(Rectangle(3.0, 4.0)))
