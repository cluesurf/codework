fn add(a : Int, b : Int) -> Int {
  a + b
}

test "adds integers" {
  assert_eq(add(2, 3), 5)
}
