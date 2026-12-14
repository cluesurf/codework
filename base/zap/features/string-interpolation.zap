pub struct Status {
  pub fn format_status(name :: String, unread_count :: i64) -> String {
    "Hello, #{name} (#{unread_count} unread)"
  }

  pub fn main(_args :: [String]) -> u8 {
    format_status("Ada", 3) |> IO.puts()
    0
  }
}
