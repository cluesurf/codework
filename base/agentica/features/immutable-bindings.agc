PORT = 8080

def next_port() -> Int
  next_value = PORT + 1
  # Reassigning PORT = 9090 is rejected statically by the compiler.
  next_value
end

def main() -> Void
  puts(next_port())
end
