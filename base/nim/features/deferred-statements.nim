proc runWithTrace(): seq[string] =
  result.add("open")
  defer:
    result.add("close")
  result.add("work")

echo runWithTrace()
