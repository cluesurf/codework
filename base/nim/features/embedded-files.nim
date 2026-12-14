import std/strutils

const EmbeddedVersion = staticRead("version.txt")

proc embeddedVersionText(): string =
  EmbeddedVersion.strip()

let version = embeddedVersionText()
echo version, " len=", version.len
