re 0.1 compact
unit @defaults

fn @demo_bindings() -> (int, int) {
  %base = 10
  %next = %base + 5
  mut %counter = 0
  %counter = %counter + 1
  %counter = %counter + 1
  return (%next, %counter)
}
