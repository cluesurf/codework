version 1.1

workflow safe_value_flow {
  Array[Int] original = [10, 20, 30]
  Int head_sum = original[0] + original[1] + original[2]
  Array[Int] extended = flatten([original, [40]])

  output {
    Int sum_before = head_sum
    Int count_after = length(extended)
  }
}
