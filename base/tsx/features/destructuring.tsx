export interface Point {
  readonly x: number;
  readonly y: number;
}

const point: Point = { x: 3, y: 4 };
const pair: readonly [string, number] = ["Ada", 42];

export const { x, y } = point;
export const [name, score] = pair;

console.log({ x, y, name, score });
