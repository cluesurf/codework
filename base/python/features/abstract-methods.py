from abc import ABC, abstractmethod


class Shape(ABC):
    @abstractmethod
    def area(self) -> float:
        raise NotImplementedError

    def summary(self) -> str:
        return f"area={self.area()}"


class Rectangle(Shape):
    def __init__(self, width: float, height: float) -> None:
        self.width = width
        self.height = height

    def area(self) -> float:
        return self.width * self.height


print(Rectangle(4.0, 5.0).summary())

try:
    Shape()
except TypeError as error:
    print(error)
