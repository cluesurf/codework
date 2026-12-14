def make_adder(step: Int) -> Fn(Int) -> Int
  ->(x: Int) { x + step }
end

def main() -> Void
  add_five = make_adder(5)
  puts(add_five(7))
end
