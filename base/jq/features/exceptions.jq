def parsePositive($text):
  ($text | tonumber) as $n
  | if $n <= 0 then error("non-positive input: \($n)") else $n end;

def safeParsePositive($text):
  try parsePositive($text) catch 0;

[safeParsePositive("-4"), safeParsePositive("12")]
