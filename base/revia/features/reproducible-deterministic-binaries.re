re 0.1 compact
// Canonical UID graphs strip timestamps and paths so repeated builds match SHA-256:
//   revia build --deterministic hello.re -o build-a/hello.rvbc
//   revia build --deterministic hello.re -o build-b/hello.rvbc
unit @hello

cap @stdout: process.stdout@0.1.0

fn @main() -> process.status {
  %printed = @stdout.write("Hello, Ada!\n")
  return match %printed {
    ok(_) => process.exit(0)
    err(_) => process.exit(1)
  }
}
