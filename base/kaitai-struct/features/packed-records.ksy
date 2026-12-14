meta:
  id: header_comparison
  endian: le
seq:
  - { id: aligned, type: header }
  - { id: packed, type: packed_header }
types:
  header:
    seq:
      - { id: tag, type: u1 }
      - { id: pad, size: 3 }
      - { id: id, type: u4 }
  packed_header:
    seq:
      - { id: tag, type: u1 }
      - { id: id, type: u4 }
