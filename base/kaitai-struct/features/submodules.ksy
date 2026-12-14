meta:
  id: math
  endian: le
seq:
  - id: value
    type: s4
types:
  # Nested submodule defined inside math and only instantiated when referenced
  test:
    params:
      - id: x
        type: s4
    instances:
      square:
        value: x * x
