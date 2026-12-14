import gleam/int
import gleam/result

pub fn parse_and_double() -> Int {
  let value = "42"
  let value = result.unwrap(int.parse(value), 0)
  let value = value * 2
  value
}
