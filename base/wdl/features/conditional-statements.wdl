version 1.1

workflow record_sign {
  input {
    Int n = -3
  }
  if (n > 0) {
    String pos_label = "pos"
  }
  if (n == 0) {
    String zero_label = "zero"
  }
  if (n < 0) {
    String neg_label = "neg"
  }
  output {
    Array[String] log = select_all([pos_label, zero_label, neg_label])
  }
}
