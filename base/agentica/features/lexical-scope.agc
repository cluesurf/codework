BASE = 10

def add_base(x: Int) -> Int
  x + BASE
end

def caller() -> Int
  base = 100
  _ = base
  add_base(5)
end

def main() -> Void
  puts(caller())
end
