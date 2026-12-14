import Foundation

@main
struct Main {
    static func main() {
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

        let result = countWords(data: data)
        let limit = min(topN, result.entries.count)
        var outputLines: [String] = []
        outputLines.reserveCapacity(limit + 1)
        for i in 0..<limit {
            outputLines.append("\(result.entries[i].word) \(result.entries[i].count)")
        }
        outputLines.append("total \(result.totalWords) unique \(result.uniqueCount)")
        print(outputLines.joined(separator: "\n"))
    }
}
