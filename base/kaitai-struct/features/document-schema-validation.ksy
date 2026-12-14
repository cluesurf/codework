meta:
  id: invoice_document
  endian: le
seq:
  - id: id_len
    type: u2
    valid:
      min: 1
  - id: id
    type: str
    size: id_len
    encoding: UTF-8
  - id: item_count
    type: u2
    valid:
      min: 1
  - id: items
    type: f8
    repeat: expr
    repeat-expr: item_count
    valid:
      expr: _ >= 0.0
