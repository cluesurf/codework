import std/strutils

proc demoShadowing(): int =
  let value = "42"
  block:
    let value = parseInt(value)
    block:
      let value = value * 2
      return value

echo demoShadowing()
