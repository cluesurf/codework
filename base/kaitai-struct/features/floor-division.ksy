meta:
  id: floor_div_demo
  endian: le
instances:
  pos_quotient:
    value: 7 / 2
  # Integer '/' in Kaitai Struct uses floor division toward negative infinity (-4, not -3)
  neg_floor_quotient:
    value: -7 / 2
  matches_floor:
    value: pos_quotient == 3 and neg_floor_quotient == -4
