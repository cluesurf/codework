pub struct Math {
  pub fn add(a :: i64, b :: i64) -> i64 {
    a + b
  }

  test "add returns the sum of two integers" {
    assert add(2, 3) == 5
  }
}
