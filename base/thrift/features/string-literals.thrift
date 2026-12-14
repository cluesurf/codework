// Escaped quote and newline characters inside a Thrift string constant
const string GREETING = "Hello, \"world\"\n"

struct GreetingPayload {
  1: required string text = GREETING,
}
