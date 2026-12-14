enum TrafficLight {
  Red
  Yellow
  Green
} derive(Eq, Show)

fn next_light(light : TrafficLight) -> TrafficLight {
  match light {
    Red => Green
    Green => Yellow
    Yellow => Red
  }
}

fn main {
  println("\{next_light(Red)} \{next_light(Green)} \{next_light(Yellow)}")
}
