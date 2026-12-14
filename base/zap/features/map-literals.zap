pub struct Maps {
  pub fn main(_args :: [String]) -> u8 {
    ports = %{"http" => 80, "https" => 443, "ssh" => 22}
    "#{ports["https"]}" |> IO.puts()
    0
  }
}
