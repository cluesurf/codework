meta:
  id: default_immutability
  endian: le
instances:
  # Bindings cannot be reassigned anywhere in a Kaitai Struct schema
  base:
    value: 10
  next:
    value: base + 5
  counter_step2:
    value: 2
