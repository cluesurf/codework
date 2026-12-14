template logHere(): string =
  let info = instantiationInfo()
  info.filename & ":" & $info.line

echo logHere()
