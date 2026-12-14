pub struct Pipeline {
  pub fn format_name(raw :: String) -> String {
    raw
    |> String.trim()
    |> String.split(" ")
    |> List.map(&String.capitalize/1)
    |> Enum.join(" ")
  }

  pub fn main(_args :: [String]) -> u8 {
    format_name(" ada lovelace ") |> IO.puts()
    0
  }
}
