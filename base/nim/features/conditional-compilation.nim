proc platformSep(): string =
  when defined(windows):
    "\\"
  else:
    "/"

echo platformSep()
