@module("node:fs") external readFileBytes: string => array<int> = "readFileSync"
@module("node:fs") external writeFileBytes: (string, unknown) => unit = "writeFileSync"
@val @scope("Buffer") external bufferFromString: (string, string) => unknown = "from"
@val @scope("Buffer") external bufferFromArray: array<int> => unknown = "from"
@val @scope("Buffer") external bufferConcat: array<unknown> => unknown = "concat"
@val @scope("process") external argv: array<string> = "argv"

let inputPath = argv->Array.get(2)->Option.getOrThrow
let outputPath = argv->Array.get(3)->Option.getOrThrow
let outWidth = argv->Array.get(4)->Option.flatMap(Int.fromString)->Option.getOrThrow
let outHeight = argv->Array.get(5)->Option.flatMap(Int.fromString)->Option.getOrThrow

let summary = Code.processPpmBytes(readFileBytes(inputPath), outWidth, outHeight)
let header = bufferFromString(`P5\n${Int.toString(outWidth)} ${Int.toString(outHeight)}\n255\n`, "ascii")
writeFileBytes(outputPath, bufferConcat([header, bufferFromArray(summary.pixels)]))
Console.log(
  `dimensions ${Int.toString(outWidth)}x${Int.toString(outHeight)} min ${Int.toString(summary.minimumPixel)} max ${Int.toString(summary.maximumPixel)} mean ${Float.toFixed(summary.meanPixel, ~digits=4)} sum ${Int.toString(summary.pixelSum)}`,
)
