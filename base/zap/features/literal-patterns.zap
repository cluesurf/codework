pub struct HttpStatus {
  pub fn http_label(200) -> String { "ok" }
  pub fn http_label(404) -> String { "not_found" }
  pub fn http_label(500) -> String { "server_error" }
  pub fn http_label(_code :: i64) -> String { "other" }

  pub fn main(_args :: [String]) -> u8 {
    "#{http_label(200)}, #{http_label(404)}, #{http_label(418)}" |> IO.puts()
    0
  }
}
