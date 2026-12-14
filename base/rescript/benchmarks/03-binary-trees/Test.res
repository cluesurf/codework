@val @scope("process") external argv: array<string> = "argv"

let maximumDepth = switch argv->Array.get(2)->Option.flatMap(Int.fromString) {
| Some(value) => value
| None => 14
}

Code.runBinaryTrees(maximumDepth)->Array.forEach(line => Console.log(line))
