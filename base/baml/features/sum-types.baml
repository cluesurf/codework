class Circle {
  radius: float
}

class Rectangle {
  width: float
  height: float
}

type Shape = Circle | Rectangle

function area(shape: Shape) -> float {
  match (shape) {
    let circle: Circle => 3.141592653589793 * circle.radius * circle.radius,
    let rect: Rectangle => rect.width * rect.height,
  }
}

function main() -> void {
  log.info(area(Circle { radius: 2.0 }));
  log.info(area(Rectangle { width: 3.0, height: 4.0 }));
}
