version 1.1

task add_fast {
  input {
    Int a
    Int b
  }
  command <<<
    python3 -c "print(~{a} + ~{b})"
  >>>
  output {
    Int sum = read_int(stdout())
  }
}
