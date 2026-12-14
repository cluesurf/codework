library "type_aliases";

alias Point2D = (f64, f64);

fn AbsValue(value: f64) -> f64 {
  return if value < 0.0 then -value else value;
}

fn Manhattan(point: Point2D) -> f64 {
  return AbsValue(point.0) + AbsValue(point.1);
}

fn VerifyAlias() -> f64 {
  let plain_tuple: (f64, f64) = (3.0, 4.0);
  return Manhattan(plain_tuple);
}
