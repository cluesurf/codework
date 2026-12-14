meta:
  id: radix_demo
  endian: le
instances:
  bin_val:
    value: 0b101010
  oct_val:
    value: 0o52
  hex_val:
    value: 0x2a
  all_equal:
    value: bin_val == oct_val and oct_val == hex_val and hex_val == 42
