module Adder {
  fun add (a : Number, b : Number) : Number {
    a + b
  }
}

suite "Adder" {
  test "adds two numbers" {
    Adder.add(2, 3) == 5
  }
}
