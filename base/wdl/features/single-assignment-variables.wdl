version 1.1

workflow single_assignment {
  Int answer = 42
  Boolean consistent = (answer == 42)
  # Declaring a second `Int answer = 99` in this scope is a static error

  output {
    Int value = answer
    Boolean matches = consistent
  }
}
