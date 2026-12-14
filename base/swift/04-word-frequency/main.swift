import Foundation

let args = CommandLine.arguments
guard args.count >= 2 else {
    fputs("Usage: main <input_file> [top_n]\n", stderr)
    exit(1)
}

let inputPath = args[1]
let topN = args.count > 2 ? max(0, Int(args[2]) ?? 10) : 10

let data: Data
do {
    data = try Data(contentsOf: URL(fileURLWithPath: inputPath))
} catch {
    fputs("Failed to read \(inputPath): \(error)\n", stderr)
    exit(1)
}

var counts: [String: Int] = [:]
var totalWords = 0
var wordBuffer: [UInt8] = []
wordBuffer.reserveCapacity(64)

@inline(__always)
func flushWord() {
    guard !wordBuffer.isEmpty else { return }
    let word = String(decoding: wordBuffer, as: UTF8.self)
    counts[word, default: 0] += 1
    totalWords += 1
    wordBuffer.removeAll(keepingCapacity: true)
}

data.withUnsafeBytes { rawBuffer in
    guard let base = rawBuffer.bindMemory(to: UInt8.self).baseAddress else { return }
    let count = rawBuffer.count
    for i in 0..<count {
        let byte = base[i]
        if byte >= 65 && byte <= 90 {
            wordBuffer.append(byte &+ 32)
        } else if byte >= 97 && byte <= 122 {
            wordBuffer.append(byte)
        } else {
            flushWord()
        }
    }
    flushWord()
}

let sorted = counts.sorted { a, b in
    if a.value != b.value {
        return a.value > b.value
    }
    return a.key.utf8.lexicographicallyPrecedes(b.key.utf8)
}

let limit = min(topN, sorted.count)
var outputLines: [String] = []
outputLines.reserveCapacity(limit + 1)
for i in 0..<limit {
    outputLines.append("\(sorted[i].key) \(sorted[i].value)")
}
outputLines.append("total \(totalWords) unique \(counts.count)")
print(outputLines.joined(separator: "\n"))
