let version_text : String = import "version.txt" as 'Text in
let trimmed = std.string.trim version_text in
{
  version = trimmed,
  length = std.string.length trimmed,
}
