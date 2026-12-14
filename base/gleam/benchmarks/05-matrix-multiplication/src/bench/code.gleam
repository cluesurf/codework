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

fn transpose_loop(
  matrix: TupleArray(Float),
  size: Int,
  col: Int,
  row: Int,
  acc: List(Float),
) -> List(Float) {
  case col < 0 {
    True -> acc
    False ->
      case row < 0 {
        True -> transpose_loop(matrix, size, col - 1, size - 1, acc)
        False -> {
          let value = tuple_get(row * size + col + 1, matrix)
          transpose_loop(matrix, size, col, row - 1, [value, ..acc])
        }
      }
  }
}

fn transpose_matrix(
  matrix: TupleArray(Float),
  size: Int,
) -> TupleArray(Float) {
  transpose_loop(matrix, size, size - 1, size - 1, [])
  |> list_to_tuple
}

fn dot_product(
  left: TupleArray(Float),
  right_t: TupleArray(Float),
  left_index: Int,
  right_index: Int,
  remaining: Int,
  acc: Float,
) -> Float {
  case remaining <= 0 {
    True -> acc
    False -> {
      let a = tuple_get(left_index, left)
      let b = tuple_get(right_index, right_t)
      dot_product(
        left,
        right_t,
        left_index + 1,
        right_index + 1,
        remaining - 1,
        acc +. a *. b,
      )
    }
  }
}

fn multiply_cells(
  left: TupleArray(Float),
  right_t: TupleArray(Float),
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
            right_t,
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
          let value =
            dot_product(
              left,
              right_t,
              row * size + 1,
              col * size + 1,
              size,
              0.0,
            )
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
            right_t,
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

  let right_t = transpose_matrix(right, size)
  let mid = size / 2
  let #(trace, sum, c00, cmid, clast) =
    multiply_cells(
      left,
      right_t,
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
