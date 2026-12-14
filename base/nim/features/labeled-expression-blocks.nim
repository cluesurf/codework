import std/strutils

proc resolvePort(raw: string): int =
  let port = block:
    var value = 8080
    block cfg:
      if raw.len == 0:
        break cfg
      value = parseInt(raw)
    value
  port

echo resolvePort("")
echo resolvePort("9000")
