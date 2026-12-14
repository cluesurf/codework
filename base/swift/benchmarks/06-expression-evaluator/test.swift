import Foundation

@main
struct Main {
    static func main() {
        let args = CommandLine.arguments
        guard args.count >= 2 else {
            fputs("Usage: main <input_file>\n", stderr)
            exit(1)
        }

        let content: String
        do {
            content = try String(contentsOfFile: args[1], encoding: .utf8)
        } catch {
            fputs("Failed to read \(args[1]): \(error)\n", stderr)
            exit(1)
        }

        let posixLocale = Locale(identifier: "en_US_POSIX")
        var outputLines: [String] = []
        for rawLine in content.split(omittingEmptySubsequences: false, whereSeparator: { $0 == "\n" || $0 == "\r" }) {
            let line = rawLine.trimmingCharacters(in: .whitespacesAndNewlines)
            if line.isEmpty || line.hasPrefix("#") {
                continue
            }
            do {
                let value = try evaluateLine(line)
                let normalized = abs(value) < 1e-12 ? 0.0 : value
                let formatted = String(format: "%.6f", locale: posixLocale, normalized)
                outputLines.append("ok \(formatted)")
            } catch let error as EvalError {
                outputLines.append("error \(error.tag)")
            } catch {
                outputLines.append("error syntax_error")
            }
        }

        print(outputLines.joined(separator: "\n"))
    }
}
