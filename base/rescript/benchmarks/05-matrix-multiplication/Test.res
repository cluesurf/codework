@module("node:fs") external readFileSync: (string, string) => string = "readFileSync"
@val @scope("process") external argv: array<string> = "argv"

let inputPath = argv->Array.get(2)->Option.getOrThrow
let tokens =
  readFileSync(inputPath, "utf8")
  ->String.trim
  ->String.splitByRegExp(%re("/\s+/"))
  ->Array.filterMap(item => item)

let size = tokens->Array.getUnsafe(0)->Int.fromString->Option.getOrThrow
let cellCount = size * size
let left = Array.make(~length=cellCount, 0.0)
let right = Array.make(~length=cellCount, 0.0)
for index in 0 to cellCount - 1 {
  left->Array.setUnsafe(index, tokens->Array.getUnsafe(1 + index)->Float.fromString->Option.getOrThrow)
  right->Array.setUnsafe(
    index,
    tokens->Array.getUnsafe(1 + cellCount + index)->Float.fromString->Option.getOrThrow,
  )
}

let summary = Code.multiplyMatrices(size, left, right)
let format = (value: float) => Float.toFixed(value, ~digits=6)
Console.log(`size ${Int.toString(summary.size)}`)
Console.log(`trace ${format(summary.trace)}`)
Console.log(`sum ${format(summary.total)}`)
Console.log(
  `corners ${format(summary.firstCorner)} ${format(summary.middleCorner)} ${format(summary.lastCorner)}`,
)
