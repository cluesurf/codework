import Foundation

@main
struct Main {
    static func main() {
        let args = CommandLine.arguments
        guard args.count >= 2 else {
            fputs("Usage: main <input_file>\n", stderr)
            exit(1)
        }

        let inputPath = args[1]
        let data: Data
        do {
            data = try Data(contentsOf: URL(fileURLWithPath: inputPath))
        } catch {
            fputs("Failed to read \(inputPath): \(error)\n", stderr)
            exit(1)
        }

        var numbers: [Double] = []
        data.withUnsafeBytes { rawBuffer in
            guard let base = rawBuffer.bindMemory(to: UInt8.self).baseAddress else { return }
            let count = rawBuffer.count
            var i = 0
            while i < count {
                while i < count && (base[i] == 32 || base[i] == 9 || base[i] == 10 || base[i] == 13) {
                    i += 1
                }
                let start = i
                while i < count && base[i] != 32 && base[i] != 9 && base[i] != 10 && base[i] != 13 {
                    i += 1
                }
                if i > start {
                    let slice = UnsafeBufferPointer(start: base.advanced(by: start), count: i - start)
                    let token = String(decoding: slice, as: UTF8.self)
                    if let value = Double(token) {
                        numbers.append(value)
                    }
                }
            }
        }

        guard !numbers.isEmpty else {
            fputs("Empty matrix input\n", stderr)
            exit(1)
        }

        let n = Int(numbers[0])
        let count = n * n
        guard numbers.count >= 1 + 2 * count else {
            fputs("Incomplete matrix input\n", stderr)
            exit(1)
        }

        var a = [Double](repeating: 0.0, count: count)
        var b = [Double](repeating: 0.0, count: count)
        for idx in 0..<count {
            a[idx] = numbers[1 + idx]
            b[idx] = numbers[1 + count + idx]
        }

        let summary = multiplyMatrices(size: n, left: a, right: b)

        let posixLocale = Locale(identifier: "en_US_POSIX")
        func fmt(_ value: Double) -> String {
            let normalized = abs(value) < 1e-12 ? 0.0 : value
            return String(format: "%.6f", locale: posixLocale, normalized)
        }

        print("size \(summary.size)")
        print("trace \(fmt(summary.trace))")
        print("sum \(fmt(summary.sum))")
        print("corners \(fmt(summary.c00)) \(fmt(summary.cmid)) \(fmt(summary.clast))")
    }
}
