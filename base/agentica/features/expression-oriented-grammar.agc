def parity_label(n: Int) -> String
  label = if n % 2 == 0
    "even"
  else
    "odd"
  end
  label
end

def main() -> Void
  puts(parity_label(8))
  puts(parity_label(7))
end
