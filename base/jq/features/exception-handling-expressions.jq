def parseOrDefault($text; $fallback):
  try ($text | tonumber) catch $fallback;

[parseOrDefault("42"; 0), parseOrDefault("invalid"; 0)]
