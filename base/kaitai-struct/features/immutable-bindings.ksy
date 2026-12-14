meta:
  id: immutable_port
  endian: le
instances:
  # All Kaitai Struct fields and value instances are immutable constants
  port:
    value: 8080
  next_port:
    value: port + 1
