type Point2D = float[]

function absFloat(value: float) -> float {
  if (value < 0.0) { -value } else { value }
}

function manhattan(point: Point2D) -> float {
  absFloat(point[0]) + absFloat(point[1])
}

function main() -> void {
  let raw: float[] = [3.0, 4.0];
  log.info(manhattan(raw));
}
