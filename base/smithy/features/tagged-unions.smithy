$version: "2.0"

namespace example.shapes

union Shape {
    circle: Circle
    rect: Rect
}

structure Circle {
    @required
    radius: Double
}

structure Rect {
    @required
    width: Double
    @required
    height: Double
}

operation Area {
    input := { @required shape: Shape }
    output := { @required area: Double }
}
