re 0.1 compact
unit @sandboxed_app

// Granted only read access to ./config.json; net.http is intentionally omitted.
cap @config: fs.read@0.1.0(path: "./config.json")
cap @stdout: process.stdout@0.1.0

fn @main() -> process.status {
  %loaded = @config.read_utf8("./config.json")
  // Any network request to https://example.com fails without a net capability.
  return match %loaded {
    ok(%text) => {
      %w = @stdout.write(%text)
      process.exit(0)
    }
    err(_) => process.exit(1)
  }
}
