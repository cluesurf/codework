struct Celsius(Double)

struct Fahrenheit(Double)

fn is_boiling(temp : Celsius) -> Bool {
  temp.0 >= 100.0
}

fn main {
  let water = Celsius(100.0)
  let _other = Fahrenheit(100.0)
  // is_boiling(_other) // compile error: expected Celsius, found Fahrenheit
  println(is_boiling(water))
}
