export abstract class Shape {
  abstract area(): f64;

  summary(): string {
    return `area=${this.area()}`;
  }
}

export class Rectangle extends Shape {
  width: f64;
  height: f64;

  constructor(width: f64, height: f64) {
    super();
    this.width = width;
    this.height = height;
  }

  area(): f64 {
    return this.width * this.height;
  }
}

const rectangle = new Rectangle(4.0, 5.0);
assert(rectangle.area() == 20.0);
assert(rectangle.summary() == "area=20.0");
// Compile error: cannot instantiate abstract class Shape directly.
// new Shape();
