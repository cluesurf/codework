import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/order.{type Order, Eq}
import gleam/string

@external(erlang, "erlang", "list_to_binary")
fn bytes_to_string(bytes: List(Int)) -> String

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

pub fn count(
  bytes: BitArray,
  top_n: Int,
) -> #(List(#(String, Int)), Int, Int) {
  let #(counts, total) = scan_bytes(bytes, [], dict.new(), 0)
  let sorted = list.sort(dict.to_list(counts), compare_entries)
  let top_entries = list.take(sorted, top_n)
  #(top_entries, total, dict.size(counts))
}
