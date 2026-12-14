function add(a: int, b: int) -> int {
  a + b
}

test AddsIntegers {
  functions [add]
  args {
    a 2
    b 3
  }
  @@assert({{ this == 5 }})
}
