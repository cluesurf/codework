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
  let requested = case cli_args() {
    [first, ..] -> result.unwrap(int.parse(first), 14)
    [] -> 14
  }

  let #(stretch_depth, stretch_check, depth_rows, max_depth, long_check) =
    code.solve(requested)

  io.println(
    "stretch tree of depth "
    <> int.to_string(stretch_depth)
    <> "\t check: "
    <> int.to_string(stretch_check),
  )

  list.each(depth_rows, fn(row) {
    let #(iterations, depth, total) = row
    io.println(
      int.to_string(iterations)
      <> "\t trees of depth "
      <> int.to_string(depth)
      <> "\t check: "
      <> int.to_string(total),
    )
  })

  io.println(
    "long lived tree of depth "
    <> int.to_string(max_depth)
    <> "\t check: "
    <> int.to_string(long_check),
  )
}
