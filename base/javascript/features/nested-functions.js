function hypotenuse(width, height) {
  function square(value) {
    return value * value
  }
  return Math.sqrt(square(width) + square(height))
}

console.log(hypotenuse(3.0, 4.0))
console.log(hypotenuse(5.0, 12.0))
