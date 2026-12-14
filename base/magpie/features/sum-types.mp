module geometry.shape
exports { @area }
imports { }
digest "0000000000000000"

enum TShape {
  Circle { radius: f64 }
  Rectangle { width: f64, height: f64 }
}

fn @area(shape: TShape) -> f64 {
bb0:
  %res: f64 = match %shape {
    TShape::Circle { radius } => f.mul { lhs=const.f64 3.141592653589793, rhs=f.mul { lhs=%radius, rhs=%radius } }
    TShape::Rectangle { width, height } => f.mul { lhs=%width, rhs=%height }
  }
  ret %res
}
