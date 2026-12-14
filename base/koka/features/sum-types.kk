import std/num/float64

pub type shape
  Circle(radius : float64)
  Rectangle(width : float64, height : float64)

pub fun area(s : shape) : float64
  match s
    Circle(r) -> pi * r * r
    Rectangle(w, h) -> w * h

pub fun main()
  println(area(Circle(2.0)).show)
  println(area(Rectangle(3.0, 4.0)).show)
