function circleArea(radius: float) -> float {
  3.141592653589793 * radius * radius
}

function main() -> void {
  let area = circleArea(2.5);
  let inf = 1.0 / 0.0;
  let nanVal = 0.0 / 0.0;
  log.info(area);
  log.info(inf);
  log.info(nanVal != nanVal);
}
