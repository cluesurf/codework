def halvings(n: Int) -> Int
  value = n
  steps = 0
  while value > 1
    value = value / 2
    steps = steps + 1
  end
  steps
end

def main() -> Void
  puts(halvings(1))
  puts(halvings(16))
end
