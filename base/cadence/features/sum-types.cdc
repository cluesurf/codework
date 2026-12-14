// Cadence represents algebraic sum types idiomatically via a closed interface
// implemented by concrete variant structs.
access(all) struct interface Shape {
    access(all) view fun area(): Fix64
}

access(all) struct Circle: Shape {
    access(all) let radius: Fix64
    init(_ radius: Fix64) { self.radius = radius }
    access(all) view fun area(): Fix64 {
        return 3.14159265 * self.radius * self.radius
    }
}

access(all) struct Rectangle: Shape {
    access(all) let width: Fix64
    access(all) let height: Fix64
    init(_ width: Fix64, _ height: Fix64) {
        self.width = width
        self.height = height
    }
    access(all) view fun area(): Fix64 { return self.width * self.height }
}

access(all) fun main(): [Fix64] {
    let shapes: [{Shape}] = [Circle(2.0), Rectangle(3.0, 4.0)]
    return [shapes[0].area(), shapes[1].area()]
}
