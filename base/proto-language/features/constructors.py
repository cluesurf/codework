class Rectangle:
    def __init__(self, width: float, height: float) -> None:
        if width <= 0 or height <= 0:
            raise ValueError("width and height must be positive")
        self.width = width
        self.height = height
        self.area = width * height


valid = Rectangle(3, 6)
assert (valid.width, valid.height, valid.area) == (3, 6, 18)
print(valid.width, valid.height, valid.area)
try:
    Rectangle(-1, 4)
except ValueError as error:
    print(f"rejected: {error}")
