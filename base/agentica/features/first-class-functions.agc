def add_one(x: Int) -> Int
  x + 1
end

def square(x: Int) -> Int
  x * x
end

def main() -> Void
  ops = [->(x: Int) { add_one(x) }, ->(x: Int) { square(x) }]
  value = 3
  for op in ops
    value = op(value)
  end
  puts(value)
end
