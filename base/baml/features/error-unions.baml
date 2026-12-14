class InvalidPort {
  raw: string
}

class OutOfRange {
  port: int
}

function parsePort(text: string) -> int throws InvalidPort | OutOfRange {
  if (text == "8080") {
    return 8080;
  }
  if (text == "0") {
    throw OutOfRange { port: 0 };
  }
  throw InvalidPort { raw: text };
}

function describePort(text: string) -> string throws never {
  let port = parsePort(text) catch (err) {
    let _: InvalidPort => return "error.InvalidPort",
    let _: OutOfRange => return "error.OutOfRange",
  };
  `${port}`
}
