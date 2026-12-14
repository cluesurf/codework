pub type traffic-light
  Red
  Yellow
  Green

// Every variant is matched with no wildcard fallback; omitting any case is a compile error.
pub fun next-light(light : traffic-light) : traffic-light
  match light
    Red -> Green
    Green -> Yellow
    Yellow -> Red

pub fun main()
  val state = next-light(Red)
  val after = next-light(state)
  match after
    Yellow -> println("Yellow")
    Red -> println("Red")
    Green -> println("Green")
