import gleam/dict.{type Dict}
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/order.{type Order, Eq}
import gleam/result
import gleam/string

type Charlist
type ErlangTerm

@external(erlang, "init", "get_plain_arguments")
fn raw_args() -> List(Charlist)

@external(erlang, "unicode", "characters_to_binary")
fn charlist_to_string(chars: Charlist) -> String

@external(erlang, "file", "read_file")
fn read_file_bytes(path: String) -> Result(BitArray, ErlangTerm)

@external(erlang, "erlang", "list_to_binary")
fn bytes_to_string(bytes: List(Int)) -> String

@external(erlang, "erlang", "halt")
fn halt(code: Int) -> Nil

fn cli_args() -> List(String) {
  list.map(raw_args(), charlist_to_string)
}

fn increment_word(counts: Dict(String, Int), word: String) -> Dict(String, Int) {
  dict.upsert(counts, word, fn(existing) {
    case existing {
      Some(count) -> count + 1
      None -> 1
    }
  })
}

fn scan_bytes(
  bytes: BitArray,
  current: List(Int),
  counts: Dict(String, Int),
  total: Int,
) -> #(Dict(String, Int), Int) {
  case bytes {
    <<byte, rest:bytes>> ->
      case byte >= 65 && byte <= 90 {
        True -> scan_bytes(rest, [byte + 32, ..current], counts, total)
        False ->
          case byte >= 97 && byte <= 122 {
            True -> scan_bytes(rest, [byte, ..current], counts, total)
            False ->
              case current {
                [] -> scan_bytes(rest, [], counts, total)
                _ -> {
                  let word = bytes_to_string(list.reverse(current))
                  let next_counts = increment_word(counts, word)
                  scan_bytes(rest, [], next_counts, total + 1)
                }
              }
          }
      }
    _ ->
      case current {
        [] -> #(counts, total)
        _ -> {
          let word = bytes_to_string(list.reverse(current))
          let next_counts = increment_word(counts, word)
          #(next_counts, total + 1)
        }
      }
  }
}

fn compare_entries(left: #(String, Int), right: #(String, Int)) -> Order {
  case int.compare(right.1, left.1) {
    Eq -> string.compare(left.0, right.0)
    other -> other
  }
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
          let #(counts, total) = scan_bytes(bytes, [], dict.new(), 0)
          let sorted = list.sort(dict.to_list(counts), compare_entries)
          let top_entries = list.take(sorted, top_n)
          list.each(top_entries, fn(entry) {
            io.println(entry.0 <> " " <> int.to_string(entry.1))
          })
          io.println(
            "total "
            <> int.to_string(total)
            <> " unique "
            <> int.to_string(dict.size(counts)),
          )
        }
        Error(_) -> {
          io.println_error("Failed to read file: " <> file_path)
          halt(1)
        }
      }
    }
    [] -> {
      io.println_error("Usage: main <input_file> [top_n]")
      halt(1)
    }
  }
}
