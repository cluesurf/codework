class Rectangle:
    def __init__(self, width, height):
        if width <= 0 or height <= 0:
            raise ValueError("width and height must be positive")
        self.width = width
        self.height = height
        self.area = width * height


rect = Rectangle(3, 6)
print(rect.width, rect.height, rect.area)
try:
    Rectangle(-1, 4)
except ValueError as error:
    print("invalid:", error)
