import bench/code
import gleam/int
import gleam/io
import gleam/list
import gleam/result

type Charlist
type ErlangTerm

@external(erlang, "init", "get_plain_arguments")
fn raw_args() -> List(Charlist)

@external(erlang, "unicode", "characters_to_binary")
fn charlist_to_string(chars: Charlist) -> String

@external(erlang, "file", "read_file")
fn read_file_bytes(path: String) -> Result(BitArray, ErlangTerm)

@external(erlang, "erlang", "halt")
fn halt(code: Int) -> Nil

fn cli_args() -> List(String) {
  list.map(raw_args(), charlist_to_string)
}

pub fn main() -> Nil {
  case cli_args() {
    [file_path, ..rest] -> {
      let top_n = case rest {
        [raw_top, ..] -> int.max(0, result.unwrap(int.parse(raw_top), 10))
        [] -> 10
      }
      case read_file_bytes(file_path) {
        Ok(bytes) -> {
          let #(top_entries, total, unique) = code.count(bytes, top_n)
          list.each(top_entries, fn(entry) {
            io.println(entry.0 <> " " <> int.to_string(entry.1))
          })
          io.println(
            "total "
            <> int.to_string(total)
            <> " unique "
            <> int.to_string(unique),
          )
        }
        Error(_) -> {
          io.println_error("Failed to read file: " <> file_path)
          halt(1)
        }
      }
    }
    [] -> {
      io.println_error("Usage: test <input_file> [top_n]")
      halt(1)
    }
  }
}
