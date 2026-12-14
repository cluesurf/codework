export type Point2D = readonly [number, number];

export function manhattan(point: Point2D): number {
  return Math.abs(point[0]) + Math.abs(point[1]);
}

const coordinates: readonly [number, number] = [3.0, 4.0];
console.log(manhattan(coordinates));
