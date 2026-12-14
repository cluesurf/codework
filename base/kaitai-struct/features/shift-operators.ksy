meta:
  id: shift_demo
  endian: le
instances:
  left_shift:
    value: 3 << 2
  arith_right:
    value: -16 >> 2
  logical_right_32:
    value: ((-16) & 0xffffffff) >> 2
