@module("node:fs") external readFileSync: (string, string) => string = "readFileSync"
@val @scope("process") external argv: array<string> = "argv"

let inputPath = argv->Array.get(2)->Option.getOrThrow
let lines = readFileSync(inputPath, "utf8")->String.split("\n")

lines->Array.forEach(rawLine => {
  let trimmed = String.trim(rawLine)
  if String.length(trimmed) > 0 && !(trimmed->String.startsWith("#")) {
    switch Code.evaluateLine(trimmed) {
    | Ok(value) =>
      let normalized = value == 0.0 ? 0.0 : value
      let formatted = Float.toFixed(normalized, ~digits=6)
      Console.log(`ok ${formatted == "-0.000000" ? "0.000000" : formatted}`)
    | Error(kind) => Console.log(`error ${kind}`)
    }
  }
})
