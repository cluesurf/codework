pub struct Booleans {
  pub fn main(_args :: [String]) -> u8 {
    is_ready :: bool = true
    has_error :: bool = false
    can_proceed = is_ready and not has_error
    blocked = not is_ready or has_error
    # Integers like 1 are rejected where bool is required.
    "#{can_proceed}, #{blocked}" |> IO.puts()
    0
  }
}
