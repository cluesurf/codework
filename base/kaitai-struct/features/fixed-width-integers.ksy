meta:
  id: fixed_widths
  endian: le
seq:
  - id: small
    type: s1
  - id: port
    type: u2
  - id: counter
    type: s8
instances:
  small_bytes:
    value: 1
  port_bytes:
    value: 2
  counter_bytes:
    value: 8
