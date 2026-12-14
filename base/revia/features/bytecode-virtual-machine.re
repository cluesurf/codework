re 0.1 compact
// Compile to portable bytecode and run on the Revia VM:
//   revia build --target vm hello.re -o hello.rvbc && revia vm hello.rvbc
unit @hello

cap @stdout: process.stdout@0.1.0

fn @main() -> process.status {
  %printed = @stdout.write("Hello, Ada!\n")
  return match %printed {
    ok(_) => process.exit(0)
    err(_) => process.exit(1)
  }
}
