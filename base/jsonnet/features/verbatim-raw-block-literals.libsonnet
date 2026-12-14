// Text blocks (|||-) keep quotes, backslashes, and line breaks verbatim.
local snippet = |||-
  {
    "path": "C:\bin\app"
  }
|||;

{
  snippet: snippet,
  hasPath: std.length(std.findSubstr(@'C:\bin\app', snippet)) > 0,
  hasKey: std.length(std.findSubstr('"path"', snippet)) > 0,
}
