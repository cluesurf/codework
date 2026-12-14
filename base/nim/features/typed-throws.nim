import std/strutils

type
  PortErrorKind = enum
    pekEmpty, pekOutOfRange
  PortError = object of CatchableError
    kind: PortErrorKind

proc parsePort(text: string): int {.raises: [PortError].} =
  if text.len == 0:
    raise (ref PortError)(kind: pekEmpty, msg: "empty")
  let port =
    try: parseInt(text)
    except ValueError: -1
  if port < 1 or port > 65535:
    raise (ref PortError)(kind: pekOutOfRange, msg: "out of range")
  port

proc handlePort(text: string): string {.raises: [].} =
  try:
    $parsePort(text)
  except PortError as err:
    case err.kind
    of pekEmpty: "empty"
    of pekOutOfRange: "out of range"

echo handlePort("8080")
echo handlePort("")
