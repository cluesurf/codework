version 1.1

workflow boolean_logic {
  Boolean is_ready = true
  Boolean has_error = false

  output {
    Boolean ready_ok = is_ready && !has_error
    Boolean blocked = !is_ready || has_error
  }
}
