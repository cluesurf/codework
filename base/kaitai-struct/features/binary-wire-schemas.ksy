meta:
  id: order_event
  endian: le
seq:
  - { id: fields, type: tagged_field, repeat: eos }
types:
  tagged_field:
    seq:
      - { id: tag, type: u1 }
      - id: value
        type:
          switch-on: tag
          cases:
            1: u8
            2: length_prefixed_str
            3: u4
  length_prefixed_str:
    seq:
      - { id: len, type: u2 }
      - { id: text, type: str, size: len, encoding: UTF-8 }
