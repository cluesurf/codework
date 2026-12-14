version 1.1

workflow immutable_by_default {
  Int base = 10
  Int next = base + 5
  Array[Int] steps = [1, 2]

  output {
    Int derived = next
    Int counter = steps[1]
  }
}
