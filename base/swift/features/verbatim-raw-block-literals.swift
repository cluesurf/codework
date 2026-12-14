let snippet = #"""
{
  "path": "C:\bin\app"
}
"""#

print(snippet.contains(#"C:\bin\app"#))
print(snippet.contains(#""path""#))
