version 1.1

workflow line_total {
  input {
    Int unit_price = 15
    Int quantity = 3
  }
  output {
    Int total = unit_price * quantity
  }
}
