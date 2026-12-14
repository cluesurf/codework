enum TrafficLight {
  Red
  Yellow
  Green
} derive(Show)

fn next_light(light : TrafficLight) -> TrafficLight {
  // Omitting any variant triggers a compile-time non-exhaustive match warning/error.
  match light {
    Red => Green
    Green => Yellow
    Yellow => Red
  }
}

fn main {
  println("\{next_light(Red)} \{next_light(Green)} \{next_light(Yellow)}")
}
