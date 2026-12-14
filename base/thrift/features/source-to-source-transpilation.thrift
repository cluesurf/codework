// Thrift compiler transpiles this IDL into typed JS and C++ source
namespace js greeter
namespace cpp greeter

service Greeter {
  string greet(1: required string name),
}
