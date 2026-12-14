class Rectangle {
  constructor(width, height) {
    if (width <= 0 || height <= 0) {
      throw new RangeError('Dimensions must be positive')
    }
    this.width = width
    this.height = height
    this.area = width * height
  }
}

const valid = new Rectangle(3, 6)
console.log(valid.width, valid.height, valid.area)

try {
  new Rectangle(-1, 4)
} catch (error) {
  console.log(error.message)
}
