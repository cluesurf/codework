import bench/code
import gleam/bit_array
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
    [raw_base_url, jobs_path, ..rest] -> {
      let concurrency = case rest {
        [raw_conc, ..] -> int.max(1, result.unwrap(int.parse(raw_conc), 4))
        [] -> 4
      }
      case read_file_bytes(jobs_path) {
        Ok(bytes) ->
          case bit_array.to_string(bytes) {
            Ok(text) -> {
              let results = code.run_tasks(raw_base_url, text, concurrency)

              let #(ok_count, fail_count, checksum) =
                list.fold(results, #(0, 0, 0), fn(acc, item) {
                  let #(ok_n, fail_n, total) = acc
                  case item.outcome {
                    code.JobOk(value) -> {
                      io.println(item.id <> " ok " <> int.to_string(value))
                      #(ok_n + 1, fail_n, total + value)
                    }
                    code.JobHttpError(status) -> {
                      io.println(
                        item.id <> " http_error " <> int.to_string(status),
                      )
                      #(ok_n, fail_n + 1, total)
                    }
                    code.JobTimeout -> {
                      io.println(item.id <> " timeout")
                      #(ok_n, fail_n + 1, total)
                    }
                  }
                })

              io.println(
                "completed "
                <> int.to_string(ok_count)
                <> " failed "
                <> int.to_string(fail_count)
                <> " checksum "
                <> int.to_string(checksum),
              )
            }
            Error(_) -> {
              io.println_error("Jobs file is not valid UTF-8: " <> jobs_path)
              halt(1)
            }
          }
        Error(_) -> {
          io.println_error("Failed to read jobs file: " <> jobs_path)
          halt(1)
        }
      }
    }
    _ -> {
      io.println_error("Usage: test <base_url> <jobs_file> <concurrency>")
      halt(1)
    }
  }
}
