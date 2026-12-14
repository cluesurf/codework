import Foundation

@main
struct Main {
    static func main() {
        let args = CommandLine.arguments
        guard args.count >= 5,
              let outW = Int(args[3]), outW > 0,
              let outH = Int(args[4]), outH > 0 else {
            fputs("Usage: main <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n", stderr)
            exit(1)
        }

        let inputPath = args[1]
        let outputPath = args[2]
        let workers = args.count > 5 ? max(1, Int(args[5]) ?? 1) : 1

        let rawData: Data
        do {
            rawData = try Data(contentsOf: URL(fileURLWithPath: inputPath))
        } catch {
            fputs("Failed to read \(inputPath): \(error)\n", stderr)
            exit(1)
        }

        guard let image = processImage(rawData: rawData, outW: outW, outH: outH, workers: workers) else {
            fputs("Invalid P6 PPM input\n", stderr)
            exit(1)
        }

        var outData = Data("P5\n\(image.width) \(image.height)\n255\n".utf8)
        outData.append(contentsOf: image.pixels)
        do {
            try outData.write(to: URL(fileURLWithPath: outputPath))
        } catch {
            fputs("Failed to write \(outputPath): \(error)\n", stderr)
            exit(1)
        }

        let posixLocale = Locale(identifier: "en_US_POSIX")
        let meanStr = String(format: "%.4f", locale: posixLocale, image.mean)
        print("dimensions \(image.width)x\(image.height) min \(image.minByte) max \(image.maxByte) mean \(meanStr) sum \(image.pixelSum)")
    }
}
