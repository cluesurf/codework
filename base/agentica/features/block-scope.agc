def scope_demo() -> List[Int]
  total = 10
  inner_total = if true
    total = 25
    total
  else
    0
  end
  [inner_total, total]
end

def main() -> Void
  puts(scope_demo())
end
