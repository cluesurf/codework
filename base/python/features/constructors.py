class Rectangle:
    def __init__(self, width: int, height: int) -> None:
        if width <= 0 or height <= 0:
            raise ValueError("width and height must be positive")
        self.width = width
        self.height = height
        self.area = width * height


box = Rectangle(3, 6)
print(box.width, box.height, box.area)

try:
    Rectangle(-1, 4)
except ValueError as error:
    print(error)
