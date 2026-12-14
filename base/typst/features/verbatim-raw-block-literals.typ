#let snippet = ```json
{
  "path": "C:\bin\app"
}
```.text

#assert(snippet.contains(`C:\bin\app`.text))
#assert(snippet.contains(`"path"`.text))
