type PortResult = { int ok } or { string err }

function PortResult parsePort(string text) {
  match (Int.of_string_opt(text)) {
    case { some: port }:
      if (port >= 1 && port <= 65535) {
        { ok: port }
      } else {
        { err: "out of range" }
      }
    case { none }: { err: "invalid port" }
  }
}

function string describeResult(PortResult result) {
  match (result) {
    case { ok: port }: "Ok({port})"
    case { err: message }: "Err({message})"
  }
}

println(describeResult(parsePort("8080")));
println(describeResult(parsePort("0")));
println(describeResult(parsePort("abc")));
