pub type traffic-light
  Red
  Yellow
  Green

pub fun next-light(light : traffic-light) : traffic-light
  match light
    Red -> Green
    Green -> Yellow
    Yellow -> Red

fun label(light : traffic-light) : string
  match light
    Red -> "Red"
    Yellow -> "Yellow"
    Green -> "Green"

pub fun main()
  println(label(next-light(Red)))
  println(label(next-light(Green)))
  println(label(next-light(Yellow)))
