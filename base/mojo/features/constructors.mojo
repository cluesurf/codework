struct Rectangle(Copyable, Movable):
    var width: Int
    var height: Int
    var area: Int

    fn __init__(out self, width: Int, height: Int) raises:
        if width <= 0 or height <= 0:
            raise Error("width and height must be positive")
        self.width = width
        self.height = height
        self.area = width * height


fn main():
    try:
        var valid = Rectangle(3, 6)
        print(valid.width, valid.height, valid.area)
        _ = Rectangle(-1, 4)
    except error:
        print(error)
