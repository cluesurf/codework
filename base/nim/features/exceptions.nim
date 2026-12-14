import std/strutils

proc parsePositive(text: string): int =
  let value = parseInt(text)
  if value <= 0:
    raise newException(ValueError, "expected positive integer")
  value

proc safePositive(text: string): int =
  try:
    parsePositive(text)
  except ValueError:
    0

echo safePositive("12")
echo safePositive("-4")
