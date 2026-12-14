enum PortErrorKind { Empty, OutOfRange }

class PortError : Error {
  var kind: PortErrorKind;
  proc init(kind: PortErrorKind) {
    super.init();
    this.kind = kind;
  }
}

proc parsePort(text: string): int throws {
  if text.isEmpty() then throw new owned PortError(PortErrorKind.Empty);
  const port = text: int;
  if port < 1 || port > 65535 then throw new owned PortError(PortErrorKind.OutOfRange);
  return port;
}

proc handlePort(text: string): string {
  try { return "port:" + parsePort(text): string; }
  catch e: PortError {
    select e.kind {
      when PortErrorKind.Empty do return "empty";
      when PortErrorKind.OutOfRange do return "out-of-range";
      otherwise do halt("unexpected PortErrorKind");
    }
  } catch { return "malformed"; }
}
assert(handlePort("8080") == "port:8080" && handlePort("") == "empty");
