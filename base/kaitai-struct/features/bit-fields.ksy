meta:
  id: packet_flags
  bit-endian: be
seq:
  - id: version
    type: b3
  - id: priority
    type: b2
  - id: active
    type: b1
  - id: reserved
    type: b2
instances:
  matches_sample:
    value: version == 5 and priority == 3 and active == 1
