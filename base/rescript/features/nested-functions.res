let hypotenuse = (width: float, height: float): float => {
  let square = (value: float): float => value *. value
  Math.sqrt(square(width) +. square(height))
}

assert(hypotenuse(3.0, 4.0) == 5.0)
assert(hypotenuse(5.0, 12.0) == 13.0)
Console.log((hypotenuse(3.0, 4.0), hypotenuse(5.0, 12.0)))
