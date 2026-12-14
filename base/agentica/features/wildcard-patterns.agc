struct Triple
  first: Int
  second: Int
  third: Int
end

def middle(triple: Triple) -> Int
  case triple
  when Triple(_, y, _)
    y
  end
end

def main() -> Void
  puts(middle(Triple(first: 10, second: 20, third: 30)))
end
