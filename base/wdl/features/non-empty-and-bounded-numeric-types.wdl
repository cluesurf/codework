version 1.1

task scale_score {
  input {
    Array[Int]+ percentages
  }
  command <<<
    python3 -c "xs=[~{sep=',' percentages}]; assert all(0 <= p <= 100 for p in xs); print(xs[0] * 10)"
  >>>
  output {
    Int scaled = read_int(stdout())
  }
}
