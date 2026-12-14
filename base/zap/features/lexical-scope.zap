pub struct Scope {
  @base 10

  pub fn add_base(x :: i64) -> i64 {
    x + @base
  }

  pub fn caller() -> i64 {
    base = 100
    _unused = base
    add_base(5)
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{caller()}" |> IO.puts()
    0
  }
}
