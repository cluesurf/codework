// Jsonnet follows JSON \uXXXX escapes, using a UTF-16 surrogate pair
// for astral code points such as U+1F680 (rocket).
local badge = '\u03BB \uD83D\uDE80';
local fromScalars = std.char(std.parseHex('03bb')) + ' ' + std.char(std.parseHex('1f680'));

{
  badge: badge,
  matchesScalars: badge == fromScalars,
  scalarValues: [std.codepoint(character) for character in std.stringChars(badge)],
}
