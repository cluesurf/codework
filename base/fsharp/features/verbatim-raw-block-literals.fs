let snippet = """{
  "path": "C:\bin\app"
}"""

printfn "%b" (snippet.Contains(@"C:\bin\app"))
printfn "%b" (snippet.Contains("\"path\""))
