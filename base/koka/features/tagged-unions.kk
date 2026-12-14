import std/num/float64

pub type shape
  Circle(radius : float64)
  Rect(width : float64, height : float64)

pub fun area(s : shape) : float64
  match s
    Circle(radius) -> pi * radius * radius
    Rect(width, height) -> width * height

pub fun main()
  println(area(Circle(2.0)).show)
  println(area(Rect(3.0, 4.0)).show)
