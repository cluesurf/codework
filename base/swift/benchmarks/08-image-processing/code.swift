import Foundation

struct ProcessedImage {
    let width: Int
    let height: Int
    let pixels: [UInt8]
    let minByte: Int
    let maxByte: Int
    let mean: Double
    let pixelSum: Int64
}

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

func processImage(rawData: Data, outW: Int, outH: Int, workers: Int = 1) -> ProcessedImage? {
    guard outW > 0, outH > 0 else { return nil }
    var inW = 0
    var inH = 0
    var gray: [Double] = []

    let parsed = rawData.withUnsafeBytes { rawBuffer -> Bool in
        let bytes = rawBuffer.bindMemory(to: UInt8.self)
        guard let header = parseP6Header(bytes) else { return false }
        inW = header.width
        inH = header.height
        guard inW > 0, inH > 0 else { return false }
        let pixelCount = inW * inH
        guard header.offset <= bytes.count, pixelCount * 3 <= bytes.count - header.offset else { return false }
        gray = [Double](repeating: 0.0, count: pixelCount)
        for i in 0..<pixelCount {
            let p = header.offset + i * 3
            gray[i] = 0.299 * Double(bytes[p]) + 0.587 * Double(bytes[p + 1]) + 0.114 * Double(bytes[p + 2])
        }
        return true
    }

    guard parsed else { return nil }

    let outCount = outW * outH
    let threadCount = max(1, min(workers, outH))
    let rowsPerWorker = (outH + threadCount - 1) / threadCount

    var resized = [Double](repeating: 0.0, count: outCount)
    gray.withUnsafeBufferPointer { grayBuf in
        resized.withUnsafeMutableBufferPointer { resizedBuf in
            guard let grayPtr = grayBuf.baseAddress, let resizedPtr = resizedBuf.baseAddress else { return }
            let runResize: (Int, Int) -> Void = { yStart, yEnd in
                for dy in yStart..<yEnd {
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
                        resizedPtr[outRow + dx] =
                            oneMinusFx * oneMinusFy * grayPtr[rowY0 + x0] +
                            fx * oneMinusFy * grayPtr[rowY0 + x1] +
                            oneMinusFx * fy * grayPtr[rowY1 + x0] +
                            fx * fy * grayPtr[rowY1 + x1]
                    }
                }
            }
            if threadCount <= 1 {
                runResize(0, outH)
            } else {
                DispatchQueue.concurrentPerform(iterations: threadCount) { t in
                    let yStart = t * rowsPerWorker
                    if yStart >= outH { return }
                    let yEnd = min(outH, yStart + rowsPerWorker)
                    runResize(yStart, yEnd)
                }
            }
        }
    }

    let weights: [Double] = [1.0, 4.0, 6.0, 4.0, 1.0]
    var blurred = [Double](repeating: 0.0, count: outCount)
    resized.withUnsafeBufferPointer { resizedBuf in
        blurred.withUnsafeMutableBufferPointer { blurredBuf in
            weights.withUnsafeBufferPointer { weightsBuf in
                guard let resizedPtr = resizedBuf.baseAddress,
                      let blurredPtr = blurredBuf.baseAddress,
                      let weightsPtr = weightsBuf.baseAddress else { return }
                let runBlur: (Int, Int) -> Void = { yStart, yEnd in
                    for y in yStart..<yEnd {
                        let outRow = y * outW
                        for x in 0..<outW {
                            var acc = 0.0
                            for ky in -2...2 {
                                let sy = clampInt(y + ky, 0, outH - 1) * outW
                                let wy = weightsPtr[ky + 2]
                                for kx in -2...2 {
                                    let sx = clampInt(x + kx, 0, outW - 1)
                                    acc += resizedPtr[sy + sx] * wy * weightsPtr[kx + 2]
                                }
                            }
                            blurredPtr[outRow + x] = acc / 256.0
                        }
                    }
                }
                if threadCount <= 1 {
                    runBlur(0, outH)
                } else {
                    DispatchQueue.concurrentPerform(iterations: threadCount) { t in
                        let yStart = t * rowsPerWorker
                        if yStart >= outH { return }
                        let yEnd = min(outH, yStart + rowsPerWorker)
                        runBlur(yStart, yEnd)
                    }
                }
            }
        }
    }

    var edges = [Double](repeating: 0.0, count: outCount)
    var localMins = [Double](repeating: Double.infinity, count: threadCount)
    var localMaxs = [Double](repeating: -Double.infinity, count: threadCount)

    blurred.withUnsafeBufferPointer { blurredBuf in
        edges.withUnsafeMutableBufferPointer { edgesBuf in
            localMins.withUnsafeMutableBufferPointer { minsBuf in
                localMaxs.withUnsafeMutableBufferPointer { maxsBuf in
                    guard let blurredPtr = blurredBuf.baseAddress,
                          let edgesPtr = edgesBuf.baseAddress,
                          let minsPtr = minsBuf.baseAddress,
                          let maxsPtr = maxsBuf.baseAddress else { return }
                    let runSobel: (Int, Int, Int) -> Void = { yStart, yEnd, worker in
                        var lmin = Double.infinity
                        var lmax = -Double.infinity
                        for y in yStart..<yEnd {
                            let ym1 = clampInt(y - 1, 0, outH - 1) * outW
                            let y0 = y * outW
                            let yp1 = clampInt(y + 1, 0, outH - 1) * outW
                            for x in 0..<outW {
                                let xm1 = clampInt(x - 1, 0, outW - 1)
                                let xp1 = clampInt(x + 1, 0, outW - 1)
                                let gx =
                                    -blurredPtr[ym1 + xm1] + blurredPtr[ym1 + xp1] -
                                    2.0 * blurredPtr[y0 + xm1] + 2.0 * blurredPtr[y0 + xp1] -
                                    blurredPtr[yp1 + xm1] + blurredPtr[yp1 + xp1]
                                let gy =
                                    -blurredPtr[ym1 + xm1] - 2.0 * blurredPtr[ym1 + x] - blurredPtr[ym1 + xp1] +
                                    blurredPtr[yp1 + xm1] + 2.0 * blurredPtr[yp1 + x] + blurredPtr[yp1 + xp1]
                                let mag = hypot(gx, gy)
                                edgesPtr[y0 + x] = mag
                                if mag < lmin { lmin = mag }
                                if mag > lmax { lmax = mag }
                            }
                        }
                        minsPtr[worker] = lmin
                        maxsPtr[worker] = lmax
                    }
                    if threadCount <= 1 {
                        runSobel(0, outH, 0)
                    } else {
                        DispatchQueue.concurrentPerform(iterations: threadCount) { t in
                            let yStart = t * rowsPerWorker
                            if yStart >= outH { return }
                            let yEnd = min(outH, yStart + rowsPerWorker)
                            runSobel(yStart, yEnd, t)
                        }
                    }
                }
            }
        }
    }

    var minVal = Double.infinity
    var maxVal = -Double.infinity
    for t in 0..<threadCount {
        if localMins[t] < minVal { minVal = localMins[t] }
        if localMaxs[t] > maxVal { maxVal = localMaxs[t] }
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

    let mean = Double(pixelSum) / Double(outCount)
    return ProcessedImage(
        width: outW,
        height: outH,
        pixels: pixels,
        minByte: minByte,
        maxByte: maxByte,
        mean: mean,
        pixelSum: pixelSum
    )
}
