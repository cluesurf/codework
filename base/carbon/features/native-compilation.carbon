// Compile directly to a standalone native binary:
// carbon compile native-compilation.carbon --output=hello
import Core library "io";

fn Run() -> i32 {
  Core.Print("Hello, Ada!");
  return 0;
}
