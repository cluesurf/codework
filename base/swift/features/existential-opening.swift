protocol Shape {
    var name: String { get }
    func area() -> Int
}

struct Circle: Shape {
    let radius: Int
    var name: String { "Circle" }
    func area() -> Int { Int(Double.pi * Double(radius * radius)) }
}

struct Square: Shape {
    let side: Int
    var name: String { "Square" }
    func area() -> Int { side * side }
}

func inspectShape<T: Shape>(_ shape: T) -> String {
    "\(shape.name) area=\(shape.area())"
}

let boxedCircle: any Shape = Circle(radius: 3)
let boxedSquare: any Shape = Square(side: 4)
print(inspectShape(boxedCircle), inspectShape(boxedSquare))
