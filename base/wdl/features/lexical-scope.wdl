version 1.1

workflow caller_scope {
  Int base = 100
  call add_base { input: x = 5 }
  output {
    Int result = add_base.sum
    Int caller_base = base
  }
}

task add_base {
  input { Int x }
  Int base = 10
  command <<< echo $((~{x} + ~{base})) >>>
  output { Int sum = read_int(stdout()) }
}
