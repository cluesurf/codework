version 1.1

task fixed_width_sizes {
  input {
    Int small = 127
    Int port = 65535
    Int counter = 1000000000000
  }
  command <<<
    python3 -c "import struct; print(struct.calcsize('b'), struct.calcsize('H'), struct.calcsize('q'))"
  >>>
  output {
    String byte_sizes = read_string(stdout())
  }
}
