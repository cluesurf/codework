export class Rectangle {
  readonly width: number
  readonly height: number
  readonly area: number

  constructor(width: number, height: number) {
    if (width <= 0 || height <= 0) {
      throw new RangeError('Dimensions must be positive')
    }
    this.width = width
    this.height = height
    this.area = width * height
  }
}

const rectangle = new Rectangle(3, 6)
console.log(rectangle.width, rectangle.height, rectangle.area)
