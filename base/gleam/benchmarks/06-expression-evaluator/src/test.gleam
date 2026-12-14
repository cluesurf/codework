import bench/code
import gleam/bit_array
import gleam/float
import gleam/io
import gleam/list
import gleam/string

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

@external(erlang, "erlang", "float_to_binary")
fn format_float_raw(value: Float, options: List(FloatFormatOption)) -> String

@external(erlang, "erlang", "halt")
fn halt(code: Int) -> Nil

fn cli_args() -> List(String) {
  list.map(raw_args(), charlist_to_string)
}

fn format_fixed6(value: Float) -> String {
  let normalized = case float.absolute_value(value) <. 1.0e-12 {
    True -> 0.0
    False -> value
  }
  format_float_raw(normalized, [Decimals(6)])
}

pub fn main() -> Nil {
  case cli_args() {
    [file_path, ..] ->
      case read_file_bytes(file_path) {
        Ok(bytes) ->
          case bit_array.to_string(bytes) {
            Ok(text) -> {
              let lines = string.split(text, "\n")
              list.each(lines, fn(raw) {
                let line = string.trim(raw)
                case string.is_empty(line) || string.starts_with(line, "#") {
                  True -> Nil
                  False ->
                    case code.evaluate_line(line) {
                      Ok(value) -> io.println("ok " <> format_fixed6(value))
                      Error(err) -> io.println("error " <> code.error_tag(err))
                    }
                }
              })
            }
            Error(_) -> {
              io.println_error("Input file is not valid UTF-8: " <> file_path)
              halt(1)
            }
          }
        Error(_) -> {
          io.println_error("Failed to read file: " <> file_path)
          halt(1)
        }
      }
    [] -> {
      io.println_error("Usage: test <input_file>")
      halt(1)
    }
  }
}
