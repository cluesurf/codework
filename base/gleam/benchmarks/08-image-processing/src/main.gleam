import gleam/bit_array
import gleam/float
import gleam/int
import gleam/io
import gleam/list
import gleam/result

type Charlist
type ErlangTerm
type Node
type RequestId
type TupleArray(a)

type FloatFormatOption {
  Decimals(Int)
}

@external(erlang, "init", "get_plain_arguments")
fn raw_args() -> List(Charlist)

@external(erlang, "unicode", "characters_to_binary")
fn charlist_to_string(chars: Charlist) -> String

@external(erlang, "file", "read_file")
fn read_file_bytes(path: String) -> Result(BitArray, ErlangTerm)

@external(erlang, "file", "write_file")
fn write_file_bytes(path: String, data: BitArray) -> ErlangTerm

@external(erlang, "erlang", "is_atom")
fn is_atom(term: ErlangTerm) -> Bool

@external(erlang, "erlang", "list_to_binary")
fn bytes_to_string(bytes: List(Int)) -> String

@external(erlang, "erlang", "list_to_binary")
fn bytes_to_bit_array(bytes: List(Int)) -> BitArray

@external(erlang, "erlang", "list_to_tuple")
fn list_to_tuple(items: List(a)) -> TupleArray(a)

@external(erlang, "erlang", "element")
fn tuple_get(index: Int, tuple: TupleArray(a)) -> a

@external(erlang, "erlang", "float_to_binary")
fn format_float_raw(value: Float, options: List(FloatFormatOption)) -> String

@external(erlang, "erlang", "node")
fn local_node() -> Node

@external(erlang, "erpc", "send_request")
fn erpc_send(node: Node, fun: fn() -> a) -> RequestId

@external(erlang, "erpc", "receive_response")
fn erpc_receive(id: RequestId) -> a

@external(erlang, "erlang", "halt")
fn halt(code: Int) -> Nil

fn cli_args() -> List(String) {
  list.map(raw_args(), charlist_to_string)
}

fn is_pnm_space(byte: Int) -> Bool {
  byte == 32 || byte == 9 || byte == 10 || byte == 13
}

fn skip_comment(bytes: BitArray) -> BitArray {
  case bytes {
    <<10, rest:bytes>> -> rest
    <<_, rest:bytes>> -> skip_comment(rest)
    _ -> <<>>
  }
}

fn skip_pnm_ws(bytes: BitArray) -> BitArray {
  case bytes {
    <<byte, rest:bytes>> ->
      case is_pnm_space(byte) {
        True -> skip_pnm_ws(rest)
        False ->
          case byte == 35 {
            True -> skip_pnm_ws(skip_comment(rest))
            False -> bytes
          }
      }
    _ -> bytes
  }
}

fn read_pnm_token_loop(
  bytes: BitArray,
  acc: List(Int),
) -> #(String, BitArray) {
  case bytes {
    <<byte, rest:bytes>> ->
      case is_pnm_space(byte) || byte == 35 {
        True -> #(bytes_to_string(list.reverse(acc)), bytes)
        False -> read_pnm_token_loop(rest, [byte, ..acc])
      }
    _ -> #(bytes_to_string(list.reverse(acc)), <<>>)
  }
}

fn read_pnm_tokens(
  bytes: BitArray,
  remaining: Int,
  acc: List(String),
) -> Result(#(List(String), BitArray), Nil) {
  case remaining <= 0 {
    True -> Ok(#(list.reverse(acc), bytes))
    False -> {
      let trimmed = skip_pnm_ws(bytes)
      let #(token, rest) = read_pnm_token_loop(trimmed, [])
      case token == "" {
        True -> Error(Nil)
        False -> read_pnm_tokens(rest, remaining - 1, [token, ..acc])
      }
    }
  }
}

fn parse_p6(bytes: BitArray) -> Result(#(Int, Int, BitArray), Nil) {
  use #(tokens, after_maxval) <- result.try(read_pnm_tokens(bytes, 4, []))
  case tokens {
    ["P6", w_str, h_str, max_str] -> {
      use width <- result.try(int.parse(w_str))
      use height <- result.try(int.parse(h_str))
      use max_val <- result.try(int.parse(max_str))
      case width > 0 && height > 0 && max_val == 255 {
        False -> Error(Nil)
        True ->
          case after_maxval {
            <<_, payload:bytes>> ->
              case bit_array.byte_size(payload) >= width * height * 3 {
                True -> Ok(#(width, height, payload))
                False -> Error(Nil)
              }
            _ -> Error(Nil)
          }
      }
    }
    _ -> Error(Nil)
  }
}

fn rgb_to_gray(
  bytes: BitArray,
  remaining: Int,
  acc: List(Float),
) -> List(Float) {
  case remaining <= 0 {
    True -> list.reverse(acc)
    False ->
      case bytes {
        <<r, g, b, rest:bytes>> -> {
          let lum =
            0.299
            *. int.to_float(r)
            +. 0.587
            *. int.to_float(g)
            +. 0.114
            *. int.to_float(b)
          rgb_to_gray(rest, remaining - 1, [lum, ..acc])
        }
        _ -> list.reverse(acc)
      }
  }
}

fn clamp_int(value: Int, lo: Int, hi: Int) -> Int {
  case value < lo {
    True -> lo
    False ->
      case value > hi {
        True -> hi
        False -> value
      }
  }
}

fn build_stripes(
  total_rows: Int,
  chunk: Int,
  start: Int,
  acc: List(#(Int, Int)),
) -> List(#(Int, Int)) {
  case start >= total_rows {
    True -> list.reverse(acc)
    False -> {
      let end = int.min(start + chunk, total_rows)
      build_stripes(total_rows, chunk, end, [#(start, end), ..acc])
    }
  }
}

fn run_row_stripes(
  total_rows: Int,
  workers: Int,
  work: fn(Int, Int) -> List(Float),
) -> List(Float) {
  let active = int.min(workers, total_rows)
  case active <= 1 {
    True -> work(0, total_rows)
    False -> {
      let chunk = { total_rows + active - 1 } / active
      let stripes = build_stripes(total_rows, chunk, 0, [])
      let node = local_node()
      let req_ids =
        list.map(stripes, fn(bounds) {
          erpc_send(node, fn() { work(bounds.0, bounds.1) })
        })
      req_ids
      |> list.map(erpc_receive)
      |> list.flatten
    }
  }
}

fn resize_row_cols(
  gray: TupleArray(Float),
  in_w: Int,
  out_w: Int,
  row_y0: Int,
  row_y1: Int,
  fy: Float,
  dx: Int,
  acc: List(Float),
) -> List(Float) {
  case dx >= out_w {
    True -> acc
    False -> {
      let sx = case out_w > 1 {
        True -> int.to_float(dx * { in_w - 1 }) /. int.to_float(out_w - 1)
        False -> 0.0
      }
      let x0 = float.truncate(float.floor(sx))
      let x1 = int.min(x0 + 1, in_w - 1)
      let fx = sx -. int.to_float(x0)
      let one_minus_fx = 1.0 -. fx
      let one_minus_fy = 1.0 -. fy

      let v00 = tuple_get(row_y0 + x0 + 1, gray)
      let v10 = tuple_get(row_y0 + x1 + 1, gray)
      let v01 = tuple_get(row_y1 + x0 + 1, gray)
      let v11 = tuple_get(row_y1 + x1 + 1, gray)

      let blended =
        one_minus_fx
        *. one_minus_fy
        *. v00
        +. fx
        *. one_minus_fy
        *. v10
        +. one_minus_fx
        *. fy
        *. v01
        +. fx
        *. fy
        *. v11
      resize_row_cols(gray, in_w, out_w, row_y0, row_y1, fy, dx + 1, [
        blended,
        ..acc
      ])
    }
  }
}

fn resize_rows_loop(
  gray: TupleArray(Float),
  in_w: Int,
  in_h: Int,
  out_w: Int,
  out_h: Int,
  dy: Int,
  y_end: Int,
  acc: List(Float),
) -> List(Float) {
  case dy >= y_end {
    True -> list.reverse(acc)
    False -> {
      let sy = case out_h > 1 {
        True -> int.to_float(dy * { in_h - 1 }) /. int.to_float(out_h - 1)
        False -> 0.0
      }
      let y0 = float.truncate(float.floor(sy))
      let y1 = int.min(y0 + 1, in_h - 1)
      let fy = sy -. int.to_float(y0)
      let next_acc =
        resize_row_cols(
          gray,
          in_w,
          out_w,
          y0 * in_w,
          y1 * in_w,
          fy,
          0,
          acc,
        )
      resize_rows_loop(gray, in_w, in_h, out_w, out_h, dy + 1, y_end, next_acc)
    }
  }
}

fn gauss_weight(offset: Int) -> Float {
  case offset {
    -2 | 2 -> 1.0
    -1 | 1 -> 4.0
    _ -> 6.0
  }
}

fn blur_kernel_x(
  src: TupleArray(Float),
  row_base: Int,
  max_x: Int,
  x: Int,
  wy: Float,
  kx: Int,
  acc: Float,
) -> Float {
  case kx > 2 {
    True -> acc
    False -> {
      let sx = clamp_int(x + kx, 0, max_x)
      let pixel = tuple_get(row_base + sx + 1, src)
      let weight = wy *. gauss_weight(kx)
      blur_kernel_x(
        src,
        row_base,
        max_x,
        x,
        wy,
        kx + 1,
        acc +. pixel *. weight,
      )
    }
  }
}

fn blur_kernel_y(
  src: TupleArray(Float),
  width: Int,
  max_x: Int,
  max_y: Int,
  x: Int,
  y: Int,
  ky: Int,
  acc: Float,
) -> Float {
  case ky > 2 {
    True -> acc /. 256.0
    False -> {
      let sy = clamp_int(y + ky, 0, max_y)
      let wy = gauss_weight(ky)
      let next_acc = blur_kernel_x(src, sy * width, max_x, x, wy, -2, acc)
      blur_kernel_y(src, width, max_x, max_y, x, y, ky + 1, next_acc)
    }
  }
}

fn blur_row_cols(
  src: TupleArray(Float),
  width: Int,
  max_x: Int,
  max_y: Int,
  y: Int,
  x: Int,
  acc: List(Float),
) -> List(Float) {
  case x >= width {
    True -> acc
    False -> {
      let value = blur_kernel_y(src, width, max_x, max_y, x, y, -2, 0.0)
      blur_row_cols(src, width, max_x, max_y, y, x + 1, [value, ..acc])
    }
  }
}

fn blur_rows_loop(
  src: TupleArray(Float),
  width: Int,
  height: Int,
  y: Int,
  y_end: Int,
  acc: List(Float),
) -> List(Float) {
  case y >= y_end {
    True -> list.reverse(acc)
    False -> {
      let next_acc =
        blur_row_cols(src, width, width - 1, height - 1, y, 0, acc)
      blur_rows_loop(src, width, height, y + 1, y_end, next_acc)
    }
  }
}

fn sobel_row_cols(
  src: TupleArray(Float),
  width: Int,
  max_x: Int,
  ym1_base: Int,
  y0_base: Int,
  yp1_base: Int,
  x: Int,
  acc: List(Float),
) -> List(Float) {
  case x >= width {
    True -> acc
    False -> {
      let xm1 = clamp_int(x - 1, 0, max_x)
      let xp1 = clamp_int(x + 1, 0, max_x)

      let p00 = tuple_get(ym1_base + xm1 + 1, src)
      let p10 = tuple_get(ym1_base + x + 1, src)
      let p20 = tuple_get(ym1_base + xp1 + 1, src)
      let p01 = tuple_get(y0_base + xm1 + 1, src)
      let p21 = tuple_get(y0_base + xp1 + 1, src)
      let p02 = tuple_get(yp1_base + xm1 + 1, src)
      let p12 = tuple_get(yp1_base + x + 1, src)
      let p22 = tuple_get(yp1_base + xp1 + 1, src)

      let gx =
        0.0
        -. p00
        +. p20
        -. 2.0
        *. p01
        +. 2.0
        *. p21
        -. p02
        +. p22
      let gy =
        0.0
        -. p00
        -. 2.0
        *. p10
        -. p20
        +. p02
        +. 2.0
        *. p12
        +. p22
      let mag = result.unwrap(float.square_root(gx *. gx +. gy *. gy), 0.0)
      sobel_row_cols(
        src,
        width,
        max_x,
        ym1_base,
        y0_base,
        yp1_base,
        x + 1,
        [mag, ..acc],
      )
    }
  }
}

fn sobel_rows_loop(
  src: TupleArray(Float),
  width: Int,
  height: Int,
  y: Int,
  y_end: Int,
  acc: List(Float),
) -> List(Float) {
  case y >= y_end {
    True -> list.reverse(acc)
    False -> {
      let max_y = height - 1
      let ym1 = clamp_int(y - 1, 0, max_y) * width
      let y0 = y * width
      let yp1 = clamp_int(y + 1, 0, max_y) * width
      let next_acc =
        sobel_row_cols(src, width, width - 1, ym1, y0, yp1, 0, acc)
      sobel_rows_loop(src, width, height, y + 1, y_end, next_acc)
    }
  }
}

fn find_min_max(
  values: List(Float),
  min_v: Float,
  max_v: Float,
) -> #(Float, Float) {
  case values {
    [] -> #(min_v, max_v)
    [head, ..tail] ->
      find_min_max(tail, float.min(min_v, head), float.max(max_v, head))
  }
}

fn normalize_pixels(
  edges: List(Float),
  min_v: Float,
  span: Float,
  min_byte: Int,
  max_byte: Int,
  sum: Int,
  acc: List(Int),
) -> #(List(Int), Int, Int, Int) {
  case edges {
    [] -> #(list.reverse(acc), min_byte, max_byte, sum)
    [mag, ..rest] -> {
      let byte = case span <. 1.0e-12 {
        True -> 0
        False -> {
          let scaled =
            float.truncate(
              float.floor({ mag -. min_v } *. 255.0 /. span +. 0.5),
            )
          clamp_int(scaled, 0, 255)
        }
      }
      normalize_pixels(
        rest,
        min_v,
        span,
        int.min(min_byte, byte),
        int.max(max_byte, byte),
        sum + byte,
        [byte, ..acc],
      )
    }
  }
}

fn format_fixed4(value: Float) -> String {
  let normalized = case float.absolute_value(value) <. 1.0e-12 {
    True -> 0.0
    False -> value
  }
  format_float_raw(normalized, [Decimals(4)])
}

pub fn main() -> Nil {
  case cli_args() {
    [input_path, output_path, raw_w, raw_h, ..rest] -> {
      let workers = case rest {
        [raw_workers, ..] -> int.max(1, result.unwrap(int.parse(raw_workers), 1))
        [] -> 1
      }
      let dims = {
        use out_w <- result.try(int.parse(raw_w))
        use out_h <- result.try(int.parse(raw_h))
        case out_w > 0 && out_h > 0 {
          True -> Ok(#(out_w, out_h))
          False -> Error(Nil)
        }
      }
      case dims, read_file_bytes(input_path) {
        Ok(#(out_w, out_h)), Ok(raw_bytes) ->
          case parse_p6(raw_bytes) {
            Ok(#(in_w, in_h, payload)) -> {
              let gray = list_to_tuple(rgb_to_gray(payload, in_w * in_h, []))
              let resized =
                run_row_stripes(out_h, workers, fn(y0, y1) {
                  resize_rows_loop(gray, in_w, in_h, out_w, out_h, y0, y1, [])
                })
                |> list_to_tuple
              let blurred =
                run_row_stripes(out_h, workers, fn(y0, y1) {
                  blur_rows_loop(resized, out_w, out_h, y0, y1, [])
                })
                |> list_to_tuple
              let edges =
                run_row_stripes(out_h, workers, fn(y0, y1) {
                  sobel_rows_loop(blurred, out_w, out_h, y0, y1, [])
                })

              let #(min_v, max_v) = case edges {
                [first, ..tail] -> find_min_max(tail, first, first)
                [] -> #(0.0, 0.0)
              }
              let span = max_v -. min_v
              let #(pixel_bytes, min_byte, max_byte, pixel_sum) =
                normalize_pixels(edges, min_v, span, 255, 0, 0, [])

              let header =
                "P5\n"
                <> int.to_string(out_w)
                <> " "
                <> int.to_string(out_h)
                <> "\n255\n"
              let pgm =
                bit_array.concat([
                  bit_array.from_string(header),
                  bytes_to_bit_array(pixel_bytes),
                ])

              case is_atom(write_file_bytes(output_path, pgm)) {
                True -> {
                  let mean =
                    int.to_float(pixel_sum) /. int.to_float(out_w * out_h)
                  io.println(
                    "dimensions "
                    <> int.to_string(out_w)
                    <> "x"
                    <> int.to_string(out_h)
                    <> " min "
                    <> int.to_string(min_byte)
                    <> " max "
                    <> int.to_string(max_byte)
                    <> " mean "
                    <> format_fixed4(mean)
                    <> " sum "
                    <> int.to_string(pixel_sum),
                  )
                }
                False -> {
                  io.println_error("Failed to write output PGM: " <> output_path)
                  halt(1)
                }
              }
            }
            Error(_) -> {
              io.println_error("Invalid binary P6 PPM input: " <> input_path)
              halt(1)
            }
          }
        _, _ -> {
          io.println_error("Invalid arguments or unreadable input file")
          halt(1)
        }
      }
    }
    _ -> {
      io.println_error(
        "Usage: main <input_ppm> <output_pgm> <out_width> <out_height> [workers]",
      )
      halt(1)
    }
  }
}
