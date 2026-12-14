import bench/code
import gleam/float
import gleam/int
import gleam/io
import gleam/list
import gleam/result

type Charlist
type ErlangTerm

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

@external(erlang, "erlang", "float_to_binary")
fn format_float_raw(value: Float, options: List(FloatFormatOption)) -> String

@external(erlang, "erlang", "halt")
fn halt(code: Int) -> Nil

fn cli_args() -> List(String) {
  list.map(raw_args(), charlist_to_string)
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
          case code.process_image(raw_bytes, out_w, out_h, workers) {
            Ok(#(pgm, min_byte, max_byte, mean, pixel_sum)) ->
              case is_atom(write_file_bytes(output_path, pgm)) {
                True ->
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
                False -> {
                  io.println_error("Failed to write output PGM: " <> output_path)
                  halt(1)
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
        "Usage: test <input_ppm> <output_pgm> <out_width> <out_height> [workers]",
      )
      halt(1)
    }
  }
}
