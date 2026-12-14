def doubled_sum() -> Int
  numbers = [1, 2, 3]
  total = 0
  for n in numbers
    total = total + n * 2
  end
  total
end

def main() -> Void
  puts(doubled_sum())
end
