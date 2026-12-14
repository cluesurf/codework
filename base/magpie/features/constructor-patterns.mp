module patterns.ctor
exports { @area }
imports { }
digest "0000000000000000"

enum TShape {
  Circle { r: f64 }
  Rect { w: f64, h: f64 }
}

fn @area(shape: TShape) -> f64 {
bb0:
  %out: f64 = match %shape {
    TShape::Circle { r } => f.mul { lhs=const.f64 3.141592653589793, rhs=f.mul { lhs=%r, rhs=%r } }
    TShape::Rect { w, h } => f.mul { lhs=%w, rhs=%h }
  }
  ret %out
}
