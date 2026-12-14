export interface Point {
  readonly x: number;
  readonly y: number;
}

export function manhattan({ x, y }: Point): number {
  return Math.abs(x) + Math.abs(y);
}

export function DistanceBadge({ x, y }: Point) {
  return <span>{manhattan({ x, y })}</span>;
}

console.log(manhattan({ x: -3, y: 4 }));
console.log(manhattan({ x: 0, y: 5 }));
