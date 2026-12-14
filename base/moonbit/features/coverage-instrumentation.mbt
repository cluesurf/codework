// Run with coverage instrumentation:
//   moon test --enable-coverage && moon coverage report -f summary
fn classify(n : Int) -> String {
  if n >= 0 {
    "non_negative"
  } else {
    "negative"
  }
}

test "positive branch covered" {
  assert_eq(classify(5), "non_negative")
}
