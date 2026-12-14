export class Rectangle {
  constructor(width, height) {
    if (width <= 0 || height <= 0) {
      throw new RangeError('Rectangle dimensions must be positive')
    }
    this.width = width
    this.height = height
    this.area = width * height
  }
}

export const rect = new Rectangle(3, 6)
