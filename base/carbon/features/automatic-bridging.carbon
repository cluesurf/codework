library "automatic_bridging";
import Cpp inline """
#include <cctype>
#include <string>
std::string ToUpper(std::string text) {
  for (char& ch : text) {
    ch = static_cast<char>(std::toupper(static_cast<unsigned char>(ch)));
  }
  return text;
}
""";

fn BridgedLength(text: Cpp.std.string) -> i64 {
  return text.size() as i64;
}

fn BridgedUpper(text: Cpp.std.string) -> Cpp.std.string {
  return Cpp.ToUpper(text);
}

fn VerifyBridging() -> (i64, Cpp.std.string) {
  let text: Cpp.std.string = Cpp.std.string("hello");
  return (BridgedLength(text), BridgedUpper(text));
}
