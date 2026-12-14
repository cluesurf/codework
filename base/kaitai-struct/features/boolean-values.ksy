meta:
  id: boolean_logic
  endian: le
instances:
  is_ready:
    value: true
  has_error:
    value: false
  can_proceed:
    value: is_ready and not has_error
  is_blocked:
    value: not is_ready or has_error
seq:
  - id: guarded_byte
    type: u1
    if: is_ready
