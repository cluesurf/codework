// Single shared IDL compiles to JS, Rust, JVM, Go, and Python targets
namespace js greeter
namespace rs greeter
namespace java com.example.greeter
namespace go greeter
namespace py greeter

service Greeter {
  string greet(1: required string name),
}
