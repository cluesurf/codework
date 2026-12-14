export type Point2D = [number, number];

export function manhattan(point: Point2D): number {
  return Math.abs(point[0]) + Math.abs(point[1]);
}

const coords: [number, number] = [3.0, 4.0];
console.log(manhattan(coords));
