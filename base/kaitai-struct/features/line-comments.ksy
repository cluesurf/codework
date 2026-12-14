# Binary record with a computed doubled value
meta:
  id: double_example
  endian: le
seq:
  - id: n
    type: s4
instances:
  # Doubles the parsed integer input
  double_value:
    value: n * 2  # multiply by 2
