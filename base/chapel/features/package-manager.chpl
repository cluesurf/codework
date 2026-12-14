// Mason.toml:
// [brick]
// name = "hello-demo"
// version = "0.1.0"
// chplVersion = "2.0.0"
//
// Build and run with Chapel's built-in package manager:
//   mason build && mason run

module HelloDemo {
  proc main() {
    writeln("hello-demo");
  }
}
