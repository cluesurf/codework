import std.fmt;
import std.math;

struct ProcessedImage {
    pgm_bytes: List<u8>;
    width: i64;
    height: i64;
    min_byte: u8;
    max_byte: u8;
    mean: f64;
    sum: i64;
}

struct P6Header {
    width: i64;
    height: i64;
    offset: i64;
}

fn clamp_i64(v: i64, lo: i64, hi: i64): i64 {
    if v < lo { return lo; }
    if v > hi { return hi; }
    return v;
}

fn parse_p6_header(buf: &List<u8>): P6Header!string {
    var i: i64 = 0;
    var tokens: List<string> = List<string>.new();
    while tokens.len() < 4 && i < buf.len() {
        while i < buf.len() && (buf[i] == 32 || buf[i] == 9 || buf[i] == 10 || buf[i] == 13) {
            i = i + 1;
        }
        if i < buf.len() && buf[i] == 35 {
            while i < buf.len() && buf[i] != 10 {
                i = i + 1;
            }
            continue;
        }
        const start: i64 = i;
        while i < buf.len() && buf[i] != 32 && buf[i] != 9 && buf[i] != 10 && buf[i] != 13 && buf[i] != 35 {
            i = i + 1;
        }
        if i > start {
            var slice: List<u8> = buf.slice(start, i);
            tokens.push(string.from_ascii(&slice));
        }
    }

    if tokens.len() < 4 || tokens[0] != "P6" {
        throw "invalid P6 PPM header";
    }
    const width: i64 = std.fmt.parse_i64(tokens[1]) ?? 0;
    const height: i64 = std.fmt.parse_i64(tokens[2]) ?? 0;
    const maxval: i64 = std.fmt.parse_i64(tokens[3]) ?? 0;
    if width <= 0 || height <= 0 || maxval != 255 {
        throw "unsupported P6 header";
    }
    return P6Header{ width: width, height: height, offset: i + 1 };
}

fn process_image(raw: &List<u8>, out_w: i64, out_h: i64): ProcessedImage!string {
    const hdr: P6Header = parse_p6_header(raw)!;
    const in_w: i64 = hdr.width;
    const in_h: i64 = hdr.height;
    const in_count: i64 = in_w * in_h;
    if raw.len() < hdr.offset + in_count * 3 {
        throw "truncated P6 pixel payload";
    }

    var gray: List<f64> = List<f64>.filled(in_count, 0.0);
    var p: i64 = 0;
    while p < in_count {
        const off: i64 = hdr.offset + p * 3;
        gray[p] = 0.299 * (raw[off] as f64)
            + 0.587 * (raw[off + 1] as f64)
            + 0.114 * (raw[off + 2] as f64);
        p = p + 1;
    }

    const out_count: i64 = out_w * out_h;
    var resized: List<f64> = List<f64>.filled(out_count, 0.0);
    var dy: i64 = 0;
    while dy < out_h {
        const sy: f64 = if out_h > 1 { (dy as f64) * ((in_h - 1) as f64) / ((out_h - 1) as f64) } else { 0.0 };
        const y0: i64 = std.math.floor(sy) as i64;
        const y1: i64 = if y0 + 1 < in_h { y0 + 1 } else { in_h - 1 };
        const fy: f64 = sy - (y0 as f64);
        var dx: i64 = 0;
        while dx < out_w {
            const sx: f64 = if out_w > 1 { (dx as f64) * ((in_w - 1) as f64) / ((out_w - 1) as f64) } else { 0.0 };
            const x0: i64 = std.math.floor(sx) as i64;
            const x1: i64 = if x0 + 1 < in_w { x0 + 1 } else { in_w - 1 };
            const fx: f64 = sx - (x0 as f64);
            const v00: f64 = gray[y0 * in_w + x0];
            const v10: f64 = gray[y0 * in_w + x1];
            const v01: f64 = gray[y1 * in_w + x0];
            const v11: f64 = gray[y1 * in_w + x1];
            resized[dy * out_w + dx] = (1.0 - fx) * (1.0 - fy) * v00
                + fx * (1.0 - fy) * v10
                + (1.0 - fx) * fy * v01
                + fx * fy * v11;
            dx = dx + 1;
        }
        dy = dy + 1;
    }

    const weights: [5]f64 = [1.0, 4.0, 6.0, 4.0, 1.0];
    var blurred: List<f64> = List<f64>.filled(out_count, 0.0);
    var y: i64 = 0;
    while y < out_h {
        var x: i64 = 0;
        while x < out_w {
            var acc: f64 = 0.0;
            var ky: i64 = -2;
            while ky <= 2 {
                const sy: i64 = clamp_i64(y + ky, 0, out_h - 1);
                const wy: f64 = weights[ky + 2];
                var kx: i64 = -2;
                while kx <= 2 {
                    const sx: i64 = clamp_i64(x + kx, 0, out_w - 1);
                    acc = acc + resized[sy * out_w + sx] * wy * weights[kx + 2];
                    kx = kx + 1;
                }
                ky = ky + 1;
            }
            blurred[y * out_w + x] = acc / 256.0;
            x = x + 1;
        }
        y = y + 1;
    }

    var edges: List<f64> = List<f64>.filled(out_count, 0.0);
    var min_v: f64 = 1.0e308;
    var max_v: f64 = -1.0e308;
    var sy_i: i64 = 0;
    while sy_i < out_h {
        const ym1: i64 = clamp_i64(sy_i - 1, 0, out_h - 1) * out_w;
        const y0: i64 = sy_i * out_w;
        const yp1: i64 = clamp_i64(sy_i + 1, 0, out_h - 1) * out_w;
        var sx_i: i64 = 0;
        while sx_i < out_w {
            const xm1: i64 = clamp_i64(sx_i - 1, 0, out_w - 1);
            const xp1: i64 = clamp_i64(sx_i + 1, 0, out_w - 1);
            const gx: f64 = -blurred[ym1 + xm1] + blurred[ym1 + xp1]
                - 2.0 * blurred[y0 + xm1] + 2.0 * blurred[y0 + xp1]
                - blurred[yp1 + xm1] + blurred[yp1 + xp1];
            const gy: f64 = -blurred[ym1 + xm1] - 2.0 * blurred[ym1 + sx_i] - blurred[ym1 + xp1]
                + blurred[yp1 + xm1] + 2.0 * blurred[yp1 + sx_i] + blurred[yp1 + xp1];
            const mag: f64 = std.math.sqrt(gx * gx + gy * gy);
            edges[y0 + sx_i] = mag;
            if mag < min_v { min_v = mag; }
            if mag > max_v { max_v = mag; }
            sx_i = sx_i + 1;
        }
        sy_i = sy_i + 1;
    }

    const span: f64 = max_v - min_v;
    const header_text: string = std.fmt.format("P5\n{} {}\n255\n", out_w, out_h);
    var pgm: List<u8> = List<u8>.with_capacity(header_text.len() + out_count);
    for hb in header_text.as_bytes() {
        pgm.push(hb);
    }

    var min_byte: u8 = 255;
    var max_byte: u8 = 0;
    var sum: i64 = 0;
    var idx: i64 = 0;
    while idx < out_count {
        var val: u8 = 0;
        if span >= 1e-12 {
            const scaled: i64 = std.math.floor((edges[idx] - min_v) * 255.0 / span + 0.5) as i64;
            val = clamp_i64(scaled, 0, 255) as u8;
        }
        pgm.push(val);
        if val < min_byte { min_byte = val; }
        if val > max_byte { max_byte = val; }
        sum = sum + (val as i64);
        idx = idx + 1;
    }

    return ProcessedImage{
        pgm_bytes: pgm,
        width: out_w,
        height: out_h,
        min_byte: min_byte,
        max_byte: max_byte,
        mean: (sum as f64) / (out_count as f64),
        sum: sum,
    };
}
