access(all) struct Rectangle {
    access(all) let width: Int
    access(all) let height: Int
    access(all) let area: Int

    init(_ width: Int, _ height: Int) {
        pre {
            width > 0 && height > 0: "dimensions must be positive"
        }
        self.width = width
        self.height = height
        self.area = width * height
    }
}

access(all) fun main(): [Int] {
    let rect = Rectangle(3, 6)
    // Rectangle(-1, 4) aborts in the constructor pre-condition.
    return [rect.width, rect.height, rect.area]
}
