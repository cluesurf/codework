class ParseError {
  message: string
}

class PrivilegedPortError {
  message: string
}

function parsePort(raw: string) -> int throws ParseError {
  if (raw == "8080") { return 8080; }
  if (raw == "80") { return 80; }
  throw ParseError { message: `invalid port: ${raw}` };
}

function checkPrivileged(port: int) -> int throws PrivilegedPortError {
  if (port < 1024) {
    throw PrivilegedPortError { message: "privileged port" };
  }
  port
}

function openPort(raw: string) -> int throws ParseError | PrivilegedPortError {
  let port = parsePort(raw);
  checkPrivileged(port)
}
