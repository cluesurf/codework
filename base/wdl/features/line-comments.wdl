version 1.1

# Double an integer input inside a workflow
workflow double_value {
  input {
    Int n
  }
  output {
    Int doubled = 2 * n  # multiply input n by 2
  }
}
