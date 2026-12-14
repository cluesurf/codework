def sum_positives(items: List[Int]) -> Int
  total = 0
  for item in items
    if item < 0
      continue
    end
    total = total + item
  end
  total
end

def main() -> Void
  puts(sum_positives([3, -1, 4, -2, 5]))
end
