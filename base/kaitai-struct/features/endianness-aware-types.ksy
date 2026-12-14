meta:
  id: network_header
seq:
  - id: port
    type: u2be
instances:
  byte0:
    value: (port >> 8) & 0xff
  byte1:
    value: port & 0xff
  is_http_alt:
    value: port == 0x1f90 and byte0 == 0x1f and byte1 == 0x90
