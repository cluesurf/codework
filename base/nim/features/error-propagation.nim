import std/strutils

type PortError = object of CatchableError

proc parsePort(raw: string): int {.raises: [PortError].} =
  try:
    result = parseInt(raw)
  except ValueError:
    raise newException(PortError, "invalid port")

proc checkPrivileged(port: int): int {.raises: [PortError].} =
  if port < 1024:
    raise newException(PortError, "privileged port")
  port

proc openPort(raw: string): int {.raises: [PortError].} =
  checkPrivileged(parsePort(raw))

echo openPort("8080")
try:
  discard openPort("80")
except PortError as err:
  echo err.msg
