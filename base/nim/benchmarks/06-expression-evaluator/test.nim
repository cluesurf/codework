import std/os
import ./code

proc main() =
  if paramCount() < 1:
    stderr.writeLine("Usage: test <input_file>")
    quit(1)

  let content = readFile(paramStr(1))
  let outBuf = evaluateContent(content)
  if outBuf.len > 0:
    stdout.write(outBuf)

main()
