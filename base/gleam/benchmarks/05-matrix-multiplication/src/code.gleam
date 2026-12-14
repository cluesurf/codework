import gleam/float
import gleam/int
import gleam/list
import gleam/result

type TupleArray(a)

@external(erlang, "erlang", "list_to_binary")
fn bytes_to_string(bytes: List(Int)) -> String

@external(erlang, "erlang", "list_to_tuple")
fn list_to_tuple(items: List(a)) -> TupleArray(a)

@external(erlang, "erlang", "element")
fn tuple_get(index: Int, tuple: TupleArray(a)) -> a

fn is_space(byte: Int) -> Bool {
  byte == 32 || byte == 9 || byte == 10 || byte == 13
}

fn tokenize_bytes(
  bytes: BitArray,
  current: List(Int),
  acc: List(String),
) -> List(String) {
  case bytes {
    <<byte, rest:bytes>> ->
      case is_space(byte) {
        True ->
          case current {
            [] -> tokenize_bytes(rest, [], acc)
            _ -> {
              let token = bytes_to_string(list.reverse(current))
              tokenize_bytes(rest, [], [token, ..acc])
            }
          }
        False -> tokenize_bytes(rest, [byte, ..current], acc)
      }
    _ ->
      case current {
        [] -> list.reverse(acc)
        _ -> {
          let token = bytes_to_string(list.reverse(current))
          list.reverse([token, ..acc])
        }
      }
  }
}

fn parse_number(token: String) -> Result(Float, Nil) {
  case float.parse(token) {
    Ok(value) -> Ok(value)
    Error(_) -> result.map(int.parse(token), int.to_float)
  }
}

fn take_floats(
  tokens: List(String),
  remaining: Int,
  acc: List(Float),
) -> Result(#(List(Float), List(String)), Nil) {
  case remaining <= 0 {
    True -> Ok(#(list.reverse(acc), tokens))
    False ->
      case tokens {
        [head, ..tail] -> {
          use value <- result.try(parse_number(head))
          take_floats(tail, remaining - 1, [value, ..acc])
        }
        [] -> Error(Nil)
      }
  }
}

fn dot_product(
  left: TupleArray(Float),
  right: TupleArray(Float),
  size: Int,
  row_base: Int,
  col: Int,
  k: Int,
  acc: Float,
) -> Float {
  case k >= size {
    True -> acc
    False -> {
      let a = tuple_get(row_base + k + 1, left)
      let b = tuple_get(k * size + col + 1, right)
      dot_product(left, right, size, row_base, col, k + 1, acc +. a *. b)
    }
  }
}

fn multiply_cells(
  left: TupleArray(Float),
  right: TupleArray(Float),
  size: Int,
  mid: Int,
  row: Int,
  col: Int,
  trace: Float,
  sum: Float,
  c00: Float,
  cmid: Float,
  clast: Float,
) -> #(Float, Float, Float, Float, Float) {
  case row >= size {
    True -> #(trace, sum, c00, cmid, clast)
    False ->
      case col >= size {
        True ->
          multiply_cells(
            left,
            right,
            size,
            mid,
            row + 1,
            0,
            trace,
            sum,
            c00,
            cmid,
            clast,
          )
        False -> {
          let value = dot_product(left, right, size, row * size, col, 0, 0.0)
          let next_trace = case row == col {
            True -> trace +. value
            False -> trace
          }
          let next_c00 = case row == 0 && col == 0 {
            True -> value
            False -> c00
          }
          let next_cmid = case row == mid && col == mid {
            True -> value
            False -> cmid
          }
          let next_clast = case row == size - 1 && col == size - 1 {
            True -> value
            False -> clast
          }
          multiply_cells(
            left,
            right,
            size,
            mid,
            row,
            col + 1,
            next_trace,
            sum +. value,
            next_c00,
            next_cmid,
            next_clast,
          )
        }
      }
  }
}

pub fn solve(
  bytes: BitArray,
) -> Result(#(Int, Float, Float, Float, Float, Float), Nil) {
  let tokens = tokenize_bytes(bytes, [], [])
  use #(size, left, right) <- result.try(case tokens {
    [size_tok, ..rest] -> {
      use size <- result.try(int.parse(size_tok))
      case size > 0 {
        False -> Error(Nil)
        True -> {
          let count = size * size
          use #(left_vals, after_left) <- result.try(
            take_floats(rest, count, []),
          )
          use #(right_vals, _) <- result.try(
            take_floats(after_left, count, []),
          )
          Ok(#(size, list_to_tuple(left_vals), list_to_tuple(right_vals)))
        }
      }
    }
    [] -> Error(Nil)
  })

  let mid = size / 2
  let #(trace, sum, c00, cmid, clast) =
    multiply_cells(
      left,
      right,
      size,
      mid,
      0,
      0,
      0.0,
      0.0,
      0.0,
      0.0,
      0.0,
    )
  Ok(#(size, trace, sum, c00, cmid, clast))
}
