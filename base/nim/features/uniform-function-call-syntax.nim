import std/strutils

proc shout(text: string): string =
  text.toUpperAscii() & "!"

echo "hello".shout()
