@module("node:fs") external readFileSync: (string, string) => string = "readFileSync"
@val @scope("process") external argv: array<string> = "argv"

let inputPath = argv->Array.get(2)->Option.getOrThrow
let topCount = argv->Array.get(3)->Option.flatMap(Int.fromString)->Option.getOr(10)
let text = readFileSync(inputPath, "utf8")
let (entries, totalWords, uniqueWords) = Code.countWords(text, topCount)

entries->Array.forEach(((word, count)) => Console.log(`${word} ${Int.toString(count)}`))
Console.log(`total ${Int.toString(totalWords)} unique ${Int.toString(uniqueWords)}`)
