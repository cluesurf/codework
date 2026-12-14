export abstract class Shape {
  abstract area(): number

  summary(): string {
    return `area=${this.area().toFixed(1)}`
  }
}

export class Rectangle extends Shape {
  constructor(
    private readonly width: number,
    private readonly height: number,
  ) {
    super()
  }

  override area(): number {
    return this.width * this.height
  }
}

const rectangle = new Rectangle(4.0, 5.0)
console.log(rectangle.summary())
// new Shape() -> compile error: Cannot create an instance of an abstract class.
