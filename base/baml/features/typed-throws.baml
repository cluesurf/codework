enum PortError {
  Empty
  OutOfRange
}

function parsePort(text: string) -> int throws PortError {
  if (text == "") {
    throw PortError.Empty;
  }
  if (text == "8080") {
    return 8080;
  }
  throw PortError.OutOfRange;
}

// `throws never` requires every PortError variant to be handled exhaustively.
function readPort(text: string) -> string throws never {
  let port = parsePort(text) catch (err) {
    PortError.Empty => return "empty port",
    PortError.OutOfRange => return "port out of range",
  };
  `${port}`
}
