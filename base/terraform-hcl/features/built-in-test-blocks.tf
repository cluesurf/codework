# Run directly with: terraform test
variables {
  a = 2
  b = 3
}

run "adds_two_numbers" {
  command = plan

  assert {
    condition     = output.sum == 5
    error_message = "Expected add(2, 3) to equal 5."
  }
}
