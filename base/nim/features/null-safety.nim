import std/options

proc findCity(code: string): Option[string] =
  if code == "BKY": some("Berkeley")
  else: none(string)

proc cityOrUnknown(code: string): string =
  findCity(code).get("unknown")

echo cityOrUnknown("BKY")
echo cityOrUnknown("ZZZ")
