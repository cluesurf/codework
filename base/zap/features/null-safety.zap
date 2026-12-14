pub struct Lookup {
  pub fn find_city(code :: String) -> Option(String) {
    case code {
      "BKY" -> Some("Berkeley")
      _ -> None
    }
  }

  pub fn city_name(code :: String) -> String {
    case find_city(code) {
      Some(city) -> city
      None -> "unknown"
    }
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{city_name("BKY")}, #{city_name("ZZZ")}" |> IO.puts()
    0
  }
}
