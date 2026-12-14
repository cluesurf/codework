module immutable_bindings {
  pure val port: int = 8080
  pure val nextPort: int = port + 1

  // Reassigning a val binding (such as port' = 9090) is rejected statically
  // because only declared state vars accept primed updates inside actions.
  run immutableTest = assert(port == 8080 and nextPort == 8081)
}
