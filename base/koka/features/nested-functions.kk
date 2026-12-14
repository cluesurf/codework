import std/num/float64

pub fun hypotenuse(width : float64, height : float64) : float64
  fun square(value : float64) : float64
    value * value
  sqrt(square(width) + square(height))

pub fun main()
  println(hypotenuse(3.0, 4.0).show)
  println(hypotenuse(5.0, 12.0).show)
