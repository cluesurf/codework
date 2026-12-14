// Verbatim single-quoted strings prefixed with `@` preserve every backslash literally.
local rawPath = @'C:\users\ada\notes.txt';

{
  rawPath: rawPath,
  matchesEscaped: rawPath == 'C:\\users\\ada\\notes.txt',
}
