import std/strutils
import results

proc parsePort(text: string): Result[int, string] =
  var port: int
  try:
    port = parseInt(text)
  except ValueError:
    return err("invalid port")
  if port < 1 or port > 65535:
    return err("out of range")
  ok(port)

echo parsePort("8080")
echo parsePort("0")
echo parsePort("abc")
