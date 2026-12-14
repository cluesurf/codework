pub struct TrackedBuffer {
  label :: String

  pub fn deinit(self :: TrackedBuffer) -> Nil {
    "dropped: #{self.label}" |> IO.puts()
  }

  pub fn main(_args :: [String]) -> u8 {
    first = %TrackedBuffer{label: "alpha"}
    second = first
    # Reference count drops from 2 to 1 when first leaves scope,
    # and deinit runs deterministically when second releases the last reference.
    "active: #{second.label}" |> IO.puts()
    0
  }
}
