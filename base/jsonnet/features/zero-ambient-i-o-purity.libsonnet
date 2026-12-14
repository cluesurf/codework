// Jsonnet provides no ambient clock, filesystem, or environment-read primitives.
local normalizeName(raw) =
  std.asciiLower(std.stripChars(raw, ' \t\n\r'));

{
  normalizeName:: normalizeName,
  cleaned: normalizeName(' Ada '),   // "ada"
}
