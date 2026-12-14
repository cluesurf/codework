import Foundation

@inline(__always)
func clampInt(_ v: Int, _ lo: Int, _ hi: Int) -> Int {
    return v < lo ? lo : (v > hi ? hi : v)
}

func parseP6Header(_ bytes: UnsafeBufferPointer<UInt8>) -> (width: Int, height: Int, offset: Int)? {
    var index = 0
    let count = bytes.count
    var tokens: [String] = []
    while tokens.count < 4 && index < count {
        while index < count && (bytes[index] == 32 || bytes[index] == 9 || bytes[index] == 10 || bytes[index] == 13) {
            index += 1
        }
        if index < count && bytes[index] == 35 {
            while index < count && bytes[index] != 10 {
                index += 1
            }
            continue
        }
        let start = index
        while index < count && bytes[index] != 32 && bytes[index] != 9 && bytes[index] != 10 && bytes[index] != 13 && bytes[index] != 35 {
            index += 1
        }
        if index > start {
            let slice = UnsafeBufferPointer(start: bytes.baseAddress!.advanced(by: start), count: index - start)
            tokens.append(String(decoding: slice, as: UTF8.self))
        }
    }
    guard tokens.count == 4, tokens[0] == "P6",
          let width = Int(tokens[1]), let height = Int(tokens[2]),
          let maxVal = Int(tokens[3]), maxVal == 255 else {
        return nil
    }
    return (width, height, index + 1)
}

let args = CommandLine.arguments
guard args.count >= 5,
      let outW = Int(args[3]), outW > 0,
      let outH = Int(args[4]), outH > 0 else {
    fputs("Usage: main <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n", stderr)
    exit(1)
}

let inputPath = args[1]
let outputPath = args[2]
_ = args.count > 5 ? max(1, Int(args[5]) ?? 1) : 1

let rawData: Data
do {
    rawData = try Data(contentsOf: URL(fileURLWithPath: inputPath))
} catch {
    fputs("Failed to read \(inputPath): \(error)\n", stderr)
    exit(1)
}

var inW = 0
var inH = 0
var gray: [Double] = []

let parsed = rawData.withUnsafeBytes { rawBuffer -> Bool in
    let bytes = rawBuffer.bindMemory(to: UInt8.self)
    guard let header = parseP6Header(bytes) else { return false }
    inW = header.width
    inH = header.height
    let pixelCount = inW * inH
    guard header.offset + pixelCount * 3 <= bytes.count else { return false }
    gray = [Double](repeating: 0.0, count: pixelCount)
    for i in 0..<pixelCount {
        let p = header.offset + i * 3
        gray[i] = 0.299 * Double(bytes[p]) + 0.587 * Double(bytes[p + 1]) + 0.114 * Double(bytes[p + 2])
    }
    return true
}

guard parsed else {
    fputs("Invalid P6 PPM input\n", stderr)
    exit(1)
}

let outCount = outW * outH
var resized = [Double](repeating: 0.0, count: outCount)
for dy in 0..<outH {
    let sy = outH > 1 ? Double(dy * (inH - 1)) / Double(outH - 1) : 0.0
    let y0 = Int(floor(sy))
    let y1 = min(y0 + 1, inH - 1)
    let fy = sy - Double(y0)
    let oneMinusFy = 1.0 - fy
    let rowY0 = y0 * inW
    let rowY1 = y1 * inW
    let outRow = dy * outW
    for dx in 0..<outW {
        let sx = outW > 1 ? Double(dx * (inW - 1)) / Double(outW - 1) : 0.0
        let x0 = Int(floor(sx))
        let x1 = min(x0 + 1, inW - 1)
        let fx = sx - Double(x0)
        let oneMinusFx = 1.0 - fx
        resized[outRow + dx] =
            oneMinusFx * oneMinusFy * gray[rowY0 + x0] +
            fx * oneMinusFy * gray[rowY0 + x1] +
            oneMinusFx * fy * gray[rowY1 + x0] +
            fx * fy * gray[rowY1 + x1]
    }
}

let weights: [Double] = [1.0, 4.0, 6.0, 4.0, 1.0]
var blurred = [Double](repeating: 0.0, count: outCount)
for y in 0..<outH {
    let outRow = y * outW
    for x in 0..<outW {
        var acc = 0.0
        for ky in -2...2 {
            let sy = clampInt(y + ky, 0, outH - 1) * outW
            let wy = weights[ky + 2]
            for kx in -2...2 {
                let sx = clampInt(x + kx, 0, outW - 1)
                acc += resized[sy + sx] * wy * weights[kx + 2]
            }
        }
        blurred[outRow + x] = acc / 256.0
    }
}

var edges = [Double](repeating: 0.0, count: outCount)
var minVal = Double.infinity
var maxVal = -Double.infinity
for y in 0..<outH {
    let ym1 = clampInt(y - 1, 0, outH - 1) * outW
    let y0 = y * outW
    let yp1 = clampInt(y + 1, 0, outH - 1) * outW
    for x in 0..<outW {
        let xm1 = clampInt(x - 1, 0, outW - 1)
        let xp1 = clampInt(x + 1, 0, outW - 1)
        let gx =
            -blurred[ym1 + xm1] + blurred[ym1 + xp1] -
            2.0 * blurred[y0 + xm1] + 2.0 * blurred[y0 + xp1] -
            blurred[yp1 + xm1] + blurred[yp1 + xp1]
        let gy =
            -blurred[ym1 + xm1] - 2.0 * blurred[ym1 + x] - blurred[ym1 + xp1] +
            blurred[yp1 + xm1] + 2.0 * blurred[yp1 + x] + blurred[yp1 + xp1]
        let mag = hypot(gx, gy)
        edges[y0 + x] = mag
        if mag < minVal { minVal = mag }
        if mag > maxVal { maxVal = mag }
    }
}

var pixels = [UInt8](repeating: 0, count: outCount)
let span = maxVal - minVal
var minByte = 255
var maxByte = 0
var pixelSum: Int64 = 0

for i in 0..<outCount {
    let val: Int
    if span < 1e-12 {
        val = 0
    } else {
        val = clampInt(Int(floor((edges[i] - minVal) * 255.0 / span + 0.5)), 0, 255)
    }
    pixels[i] = UInt8(val)
    if val < minByte { minByte = val }
    if val > maxByte { maxByte = val }
    pixelSum += Int64(val)
}

var outData = Data("P5\n\(outW) \(outH)\n255\n".utf8)
outData.append(contentsOf: pixels)
do {
    try outData.write(to: URL(fileURLWithPath: outputPath))
} catch {
    fputs("Failed to write \(outputPath): \(error)\n", stderr)
    exit(1)
}

let mean = Double(pixelSum) / Double(outCount)
let posixLocale = Locale(identifier: "en_US_POSIX")
let meanStr = String(format: "%.4f", locale: posixLocale, mean)
print("dimensions \(outW)x\(outH) min \(minByte) max \(maxByte) mean \(meanStr) sum \(pixelSum)")
