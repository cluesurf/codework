version 1.1

workflow constant_port {
  Int port = 8080
  Int next_port = port + 1
  # Reassigning `port = 9090` is rejected because WDL bindings are immutable

  output {
    Int bound_port = port
    Int secondary_port = next_port
  }
}
