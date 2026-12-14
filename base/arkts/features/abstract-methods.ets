export abstract class Shape {
  abstract area(): number;

  summary(): string {
    return `area=${this.area().toFixed(1)}`;
  }
}

export class Rectangle extends Shape {
  width: number;
  height: number;

  constructor(width: number, height: number) {
    super();
    this.width = width;
    this.height = height;
  }

  area(): number {
    return this.width * this.height;
  }
}

// Instantiating `new Shape()` directly is rejected at compile time.
const rectangle: Shape = new Rectangle(4.0, 5.0);
console.log(rectangle.summary());
