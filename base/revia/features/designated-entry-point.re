re 0.1 compact
unit @ready_app

cap @stdout: process.stdout@0.1.0

fn @main() -> process.status {
  %written = @stdout.write("ready\n")
  return match %written {
    ok(_) => process.exit(0)
    err(_) => process.exit(1)
  }
}
