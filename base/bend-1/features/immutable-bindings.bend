def compute_ports():
  port = 8080
  next_port = port + 1
  # Bindings never mutate in place; derived values bind fresh names
  return (port, next_port)

def main:
  return compute_ports()
