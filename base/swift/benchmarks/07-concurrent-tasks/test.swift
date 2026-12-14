import Foundation

@main
struct Main {
    static func main() {
        let args = CommandLine.arguments
        guard args.count >= 4 else {
            fputs("Usage: main <base_url> <jobs_file> <concurrency>\n", stderr)
            exit(1)
        }

        let baseUrl = args[1]
        let jobsPath = args[2]
        let concurrency = max(1, Int(args[3]) ?? 4)

        guard let endpoint = resolveEndpoint(baseUrl: baseUrl) else {
            fputs("Invalid base_url: \(baseUrl)\n", stderr)
            exit(1)
        }

        let jobsText: String
        do {
            jobsText = try String(contentsOfFile: jobsPath, encoding: .utf8)
        } catch {
            fputs("Failed to read \(jobsPath): \(error)\n", stderr)
            exit(1)
        }

        var jobs: [JobInput] = []
        for rawLine in jobsText.split(whereSeparator: { $0 == "\n" || $0 == "\r" }) {
            let line = rawLine.trimmingCharacters(in: .whitespacesAndNewlines)
            if line.isEmpty || line.hasPrefix("#") { continue }
            let parts = line.split(whereSeparator: { $0 == " " || $0 == "\t" })
            if parts.count >= 2, let timeout = Int(parts[1]) {
                jobs.append(JobInput(id: String(parts[0]), timeoutMs: timeout))
            }
        }

        let finalResults = runJobs(jobs, endpoint: endpoint, concurrency: concurrency)

        var okCount = 0
        var failCount = 0
        var checksum: Int64 = 0
        var outputLines: [String] = []
        outputLines.reserveCapacity(finalResults.count + 1)

        for res in finalResults {
            switch res.outcome {
            case .ok(let value):
                okCount += 1
                checksum += value
                outputLines.append("\(res.id) ok \(value)")
            case .httpError(let status):
                failCount += 1
                outputLines.append("\(res.id) http_error \(status)")
            case .timeout:
                failCount += 1
                outputLines.append("\(res.id) timeout")
            }
        }

        outputLines.append("completed \(okCount) failed \(failCount) checksum \(checksum)")
        print(outputLines.joined(separator: "\n"))
    }
}
