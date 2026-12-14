import std/strutils

type PortFormatException = object of CatchableError

proc readPort(text: string): int {.raises: [PortFormatException].} =
  try:
    result = parseInt(text)
  except ValueError:
    raise newException(PortFormatException, "bad port")

proc loadPort(text: string): int {.raises: [].} =
  # Callers under `{.raises: [].}` must handle PortFormatException explicitly.
  try:
    readPort(text)
  except PortFormatException:
    0

echo loadPort("8080")
echo loadPort("bad")
