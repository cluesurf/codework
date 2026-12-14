import std/strutils

let address = """
Line 1
Line 2"""

let lines = address.splitLines()
echo lines.len
echo address
