import std/num/float64

pub type shape
  Circle(r : float64)
  Rect(w : float64, h : float64)

pub fun area(s : shape) : float64
  match s
    Circle(r) -> pi * r * r
    Rect(w, h) -> w * h

pub fun main()
  println(area(Rect(3.0, 4.0)).show)
  println(area(Circle(2.0)).show)
