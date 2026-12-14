// Transpile to readable C++17 with: stanc --o=greet.hpp source-to-source-transpilation.stan
functions {
  void greet() {
    print("Hello, Ada!");
  }
}

transformed data {
  greet();
}
