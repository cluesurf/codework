export enum ImageError {
    InvalidHeader
    AllocFailed
}

struct HeaderInfo {
    width: i64
    height: i64
    offset: i64
}

export struct ImageResult {
    pixels: []u8
    minByte: i64
    maxByte: i64
    mean: f64
    sum: i64
}

ClampInt(v: i64, lo: i64, hi: i64): i64 {
    if v < lo { return lo }
    if v > hi { return hi }
    return v
}

ParseP6Header(alloc: &Allocator, buf: &[u8]): ImageError!HeaderInfo {
    var i: i64 = 0
    var tokens = List<String>.New(alloc)
    defer tokens.Free()

    while tokens.Len() < 4 && i < buf.Len() {
        while i < buf.Len() && (buf[i] == 32 || buf[i] == 9 || buf[i] == 10 || buf[i] == 13) {
            i += 1
        }
        if i < buf.Len() && buf[i] == 35 {
            while i < buf.Len() && buf[i] != 10 { i += 1 }
            continue
        }
        let start = i
        while i < buf.Len() && buf[i] != 32 && buf[i] != 9 && buf[i] != 10 && buf[i] != 13 && buf[i] != 35 {
            i += 1
        }
        if i > start {
            let tok = String.FromBytes(alloc, buf[start..i]) catch { return ImageError.AllocFailed }
            tokens.PushUnchecked(tok)
        }
    }

    if tokens.Len() < 4 || tokens[0] != "P6" { return ImageError.InvalidHeader }
    let w = Int.Parse(&tokens[1]) catch { return ImageError.InvalidHeader }
    let h = Int.Parse(&tokens[2]) catch { return ImageError.InvalidHeader }
    let mv = Int.Parse(&tokens[3]) catch { return ImageError.InvalidHeader }
    if mv != 255 { return ImageError.InvalidHeader }
    return HeaderInfo{ width: w, height: h, offset: i + 1 }
}

export ProcessImage(alloc: &Allocator, raw: &[u8], outW: i64, outH: i64): ImageError!ImageResult {
    let hdr = try ParseP6Header(alloc, raw)
    let inW = hdr.width
    let inH = hdr.height
    let inPixels = inW * inH

    var gray = alloc.AllocSlice<f64>(inPixels, 0.0) catch { return ImageError.AllocFailed }
    defer alloc.FreeSlice(gray)

    var p = hdr.offset
    var idx: i64 = 0
    while idx < inPixels {
        gray[idx] = 0.299 * (raw[p] as f64) + 0.587 * (raw[p + 1] as f64) + 0.114 * (raw[p + 2] as f64)
        p += 3
        idx += 1
    }

    let outPixels = outW * outH
    var resized = alloc.AllocSlice<f64>(outPixels, 0.0) catch { return ImageError.AllocFailed }
    defer alloc.FreeSlice(resized)

    var dy: i64 = 0
    while dy < outH {
        let sy = if outH > 1 { ((dy * (inH - 1)) as f64) / ((outH - 1) as f64) } else { 0.0 }
        let y0 = Float.Floor(sy) as i64
        let y1 = if y0 + 1 < inH { y0 + 1 } else { inH - 1 }
        let fy = sy - (y0 as f64)
        var dx: i64 = 0
        while dx < outW {
            let sx = if outW > 1 { ((dx * (inW - 1)) as f64) / ((outW - 1) as f64) } else { 0.0 }
            let x0 = Float.Floor(sx) as i64
            let x1 = if x0 + 1 < inW { x0 + 1 } else { inW - 1 }
            let fx = sx - (x0 as f64)
            resized[dy * outW + dx] =
                (1.0 - fx) * (1.0 - fy) * gray[y0 * inW + x0] +
                fx * (1.0 - fy) * gray[y0 * inW + x1] +
                (1.0 - fx) * fy * gray[y1 * inW + x0] +
                fx * fy * gray[y1 * inW + x1]
            dx += 1
        }
        dy += 1
    }

    let weights: [5]f64 = [1.0, 4.0, 6.0, 4.0, 1.0]
    var blurred = alloc.AllocSlice<f64>(outPixels, 0.0) catch { return ImageError.AllocFailed }
    defer alloc.FreeSlice(blurred)

    var y: i64 = 0
    while y < outH {
        var x: i64 = 0
        while x < outW {
            var acc: f64 = 0.0
            var ky: i64 = 0
            while ky < 5 {
                let syRow = ClampInt(y + ky - 2, 0, outH - 1) * outW
                let wy = weights[ky]
                var kx: i64 = 0
                while kx < 5 {
                    let sxCol = ClampInt(x + kx - 2, 0, outW - 1)
                    acc += resized[syRow + sxCol] * wy * weights[kx]
                    kx += 1
                }
                ky += 1
            }
            blurred[y * outW + x] = acc / 256.0
            x += 1
        }
        y += 1
    }

    var edges = alloc.AllocSlice<f64>(outPixels, 0.0) catch { return ImageError.AllocFailed }
    defer alloc.FreeSlice(edges)
    var minV: f64 = 1.0e308
    var maxV: f64 = -1.0e308

    y = 0
    while y < outH {
        let ym1 = ClampInt(y - 1, 0, outH - 1) * outW
        let y0 = y * outW
        let yp1 = ClampInt(y + 1, 0, outH - 1) * outW
        var x: i64 = 0
        while x < outW {
            let xl = ClampInt(x - 1, 0, outW - 1)
            let xr = ClampInt(x + 1, 0, outW - 1)
            let tl = blurred[ym1 + xl]
            let tc = blurred[ym1 + x]
            let tr = blurred[ym1 + xr]
            let ml = blurred[y0 + xl]
            let mr = blurred[y0 + xr]
            let bl = blurred[yp1 + xl]
            let bc = blurred[yp1 + x]
            let br = blurred[yp1 + xr]
            let gx = -tl + tr - 2.0 * ml + 2.0 * mr - bl + br
            let gy = -tl - 2.0 * tc - tr + bl + 2.0 * bc + br
            let mag = Float.Sqrt(gx * gx + gy * gy)
            edges[y0 + x] = mag
            if mag < minV { minV = mag }
            if mag > maxV { maxV = mag }
            x += 1
        }
        y += 1
    }

    var pixels = alloc.AllocSlice<u8>(outPixels, 0) catch { return ImageError.AllocFailed }
    let span = maxV - minV
    var minB: i64 = 255
    var maxB: i64 = 0
    var sum: i64 = 0

    if span < 1.0e-12 {
        minB = 0
        maxB = 0
    } else {
        let scale = 255.0 / span
        var i: i64 = 0
        while i < outPixels {
            let v = ClampInt(Float.Floor((edges[i] - minV) * scale + 0.5) as i64, 0, 255)
            pixels[i] = v as u8
            if v < minB { minB = v }
            if v > maxB { maxB = v }
            sum += v
            i += 1
        }
    }

    return ImageResult{
        pixels: pixels,
        minByte: minB,
        maxByte: maxB,
        mean: (sum as f64) / (outPixels as f64),
        sum: sum,
    }
}
