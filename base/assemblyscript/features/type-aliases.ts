export type Point2D = StaticArray<f64>;

export function manhattan(point: Point2D): f64 {
  return abs<f64>(point[0]) + abs<f64>(point[1]);
}

const rawPoint: StaticArray<f64> = [3.0, 4.0];
assert(manhattan(rawPoint) == 7.0);
