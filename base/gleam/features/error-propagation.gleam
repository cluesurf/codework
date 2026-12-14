import gleam/int
import gleam/result

fn parse_port(raw: String) -> Result(Int, String) {
  int.parse(raw)
  |> result.replace_error("invalid port")
}

fn check_privileged(port: Int) -> Result(Int, String) {
  case port < 1024 {
    True -> Error("privileged port")
    False -> Ok(port)
  }
}

pub fn open_port(raw: String) -> Result(Int, String) {
  use port <- result.try(parse_port(raw))
  check_privileged(port)
}

pub fn demo() -> #(Result(Int, String), Result(Int, String)) {
  #(open_port("8080"), open_port("80"))
}
