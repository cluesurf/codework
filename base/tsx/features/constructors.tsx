export class Rectangle {
  readonly width: number;
  readonly height: number;
  readonly area: number;

  constructor(width: number, height: number) {
    if (width <= 0 || height <= 0) {
      throw new RangeError("Rectangle dimensions must be positive");
    }
    this.width = width;
    this.height = height;
    this.area = width * height;
  }
}

const valid = new Rectangle(3, 6);
console.log(valid.width, valid.height, valid.area);
try {
  new Rectangle(-1, 4);
} catch (error) {
  console.log((error as Error).message);
}
