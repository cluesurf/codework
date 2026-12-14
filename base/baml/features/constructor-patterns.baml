class Circle {
  radius: float
}

class Rect {
  width: float
  height: float
}

type Shape = Circle | Rect

function area(shape: Shape) -> float {
  match (shape) {
    let circle: Circle => 3.14159 * circle.radius * circle.radius,
    let rect: Rect => rect.width * rect.height,
  }
}

function main() -> void {
  log.info(area(Rect { width: 3.0, height: 4.0 }));
  log.info(area(Circle { radius: 2.0 }));
}
