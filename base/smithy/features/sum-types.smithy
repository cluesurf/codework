$version: "2.0"

namespace example.geometry

union Shape {
    circle: Circle
    rectangle: Rectangle
}

structure Circle {
    @required
    radius: Double
}

structure Rectangle {
    @required
    width: Double
    @required
    height: Double
}

operation Area {
    input := { @required shape: Shape }
    output := { @required area: Double }
}
