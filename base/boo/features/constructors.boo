import System

class Rectangle:
    [Getter(Width)]
    private final _width as int

    [Getter(Height)]
    private final _height as int

    [Getter(Area)]
    private final _area as int

    def constructor(width as int, height as int):
        if width <= 0 or height <= 0:
            raise ArgumentOutOfRangeException("dimensions must be positive")
        _width = width
        _height = height
        _area = width * height

box = Rectangle(3, 6)
print("$(box.Width)x$(box.Height) area=$(box.Area)")  # 3x6 area=18

try:
    Rectangle(-1, 4)
except error as ArgumentOutOfRangeException:
    print("rejected: $(error.Message)")
