import bench/code
import gleam/int
import gleam/io
import gleam/list
import gleam/result

type Charlist

@external(erlang, "init", "get_plain_arguments")
fn raw_args() -> List(Charlist)

@external(erlang, "unicode", "characters_to_binary")
fn charlist_to_string(chars: Charlist) -> String

fn cli_args() -> List(String) {
  list.map(raw_args(), charlist_to_string)
}

pub fn main() -> Nil {
  let limit = case cli_args() {
    [first, ..] -> result.unwrap(int.parse(first), 1_000_000)
    [] -> 1_000_000
  }

  let #(count, last_prime, sum) = code.solve(limit)
  io.println(
    int.to_string(count)
    <> " "
    <> int.to_string(last_prime)
    <> " "
    <> int.to_string(sum),
  )
}
