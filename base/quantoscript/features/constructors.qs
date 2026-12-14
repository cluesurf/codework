class Rectangle {
    init(width, height) {
        if width <= 0 || height <= 0 {
            oops("width and height must be positive")
        }
        self.width = width
        self.height = height
        self.area = width * height
    }
}

rect = Rectangle(3, 6)
print(rect.area)
try {
    Rectangle(-1, 4)
} oops err {
    print(err)
}
