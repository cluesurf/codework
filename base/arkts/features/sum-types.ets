export class Circle {
  readonly kind: "circle" = "circle";
  radius: number;

  constructor(radius: number) {
    this.radius = radius;
  }
}

export class Rectangle {
  readonly kind: "rectangle" = "rectangle";
  width: number;
  height: number;

  constructor(width: number, height: number) {
    this.width = width;
    this.height = height;
  }
}

export type Shape = Circle | Rectangle;

export function area(shape: Shape): number {
  if (shape.kind === "circle") {
    return Math.PI * shape.radius * shape.radius;
  }
  return shape.width * shape.height;
}

console.log(area(new Circle(2.0)).toFixed(5));
console.log(area(new Rectangle(3.0, 4.0)).toFixed(1));
