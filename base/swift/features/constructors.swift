class Rectangle {
    let width: Int
    let height: Int
    let area: Int

    init?(width: Int, height: Int) {
        guard width > 0, height > 0 else { return nil }
        self.width = width
        self.height = height
        self.area = width * height
    }
}

if let rect = Rectangle(width: 3, height: 6) {
    print(rect.width, rect.height, rect.area)
}
print(Rectangle(width: -1, height: 4) == nil)
