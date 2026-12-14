def sum_pair(a: Int, b: Int) -> Int
  left = a + 1
  right = b + 1
  left + right
end

def main() -> Void
  puts(sum_pair(4, 5))
end
