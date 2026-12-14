def apply_twice(fn: Fn(Int) -> Int, value: Int) -> Int
  fn(fn(value))
end

def main() -> Void
  result = apply_twice(->(x: Int) { x + 3 }, 4)
  puts(result)
end
