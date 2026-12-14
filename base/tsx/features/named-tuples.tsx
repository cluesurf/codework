export type Point = readonly [x: number, y: number];

export function sumPoint(point: Point): number {
  const [x] = point;
  const y = point[1];
  return x + y;
}

export const point: Point = [3, 4];
console.log(point[0], point[1], sumPoint(point));
