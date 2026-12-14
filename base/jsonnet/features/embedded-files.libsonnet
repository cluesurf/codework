// `importstr` embeds a static text file into evaluation output at build time:
// local rawVersion = importstr 'version.txt';
local embeddedFromFile() =
  std.stripChars(importstr 'version.txt', ' \t\r\n');

local inlineVersion = |||-
  1.4.0
|||;

{
  embeddedFromFile:: embeddedFromFile,
  version: std.stripChars(inlineVersion, ' \t\r\n'),   // "1.4.0"
  byteLength: std.length(inlineVersion),                 // 5
}
