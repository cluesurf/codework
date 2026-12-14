meta:
  id: line_total_calc
  endian: le
params:
  - id: unit_price
    type: s4
  - id: quantity
    type: s4
instances:
  line_total:
    value: unit_price * quantity
