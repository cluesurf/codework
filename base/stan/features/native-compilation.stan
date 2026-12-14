// Build a standalone native executable with CmdStan: make native-compilation
// Run with fixed_param sampling: ./native-compilation sample algorithm=fixed_param num_samples=1
functions {
  void greet_ada() {
    print("Hello, Ada!");
  }
}

transformed data {
  greet_ada();
}
