pub struct FixedWidth {
  pub fn main(_args :: [String]) -> u8 {
    small :: i8 = 127
    port :: u16 = 65535
    counter :: i64 = 1_000_000_000_000
    "#{small} (#{@size_of(i8)}B), #{port} (#{@size_of(u16)}B), #{counter} (#{@size_of(i64)}B)" |> IO.puts()
    0
  }
}
