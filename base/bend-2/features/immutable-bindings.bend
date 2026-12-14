def next_port() -> U64:
  port = 8080
  next_value = port + 1
  # Reassigning `port = 9090` is rejected because Bend 2 has no mutable variables.
  next_value

def main() -> U64:
  next_port()
