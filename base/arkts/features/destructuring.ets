export class Point {
  x: number;
  y: number;

  constructor(x: number, y: number) {
    this.x = x;
    this.y = y;
  }
}

const point: Point = new Point(3, 4);
const pair: [string, number] = ["Ada", 42];

const { x, y } = point;
const [name, score] = pair;

console.log(x, y, name, score);
