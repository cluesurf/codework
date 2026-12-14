// Authored from upstream Goose documentation awaiting maintainer execution verification.
// Five-stage P6 PPM to P5 PGM image pipeline (grayscale, bilinear resize, Gaussian blur, Sobel, normalize).

import math;
import fmt;

struct ProcessedImage {
    pgm_bytes: u8[>..],
    width: i64,
    height: i64,
    min_byte: u8,
    max_byte: u8,
    mean: f64,
    sum: u64,
}

fn clamp_idx(v: i64, lo: i64, hi: i64) -> i64 {
    if v < lo { return lo; }
    if v > hi { return hi; }
    return v;
}

fn parse_p6_header(raw: u8[:]) -> (i64, i64, i64) {
    var i: i64 = 0;
    var tokens: u8[:][>..] = [];
    while tokens.len < 4 && i < raw.len {
        while i < raw.len && (raw[i] == 32 || raw[i] == 9 || raw[i] == 10 || raw[i] == 13) {
            i = i + 1;
        }
        if i < raw.len && raw[i] == 35 {
            while i < raw.len && raw[i] != 10 {
                i = i + 1;
            }
            continue;
        }
        let start = i;
        while i < raw.len && raw[i] != 32 && raw[i] != 9 && raw[i] != 10 && raw[i] != 13 && raw[i] != 35 {
            i = i + 1;
        }
        if i > start {
            tokens.push(raw[start..i]);
        }
    }
    let width = fmt.parse_i64(tokens[1]);
    let height = fmt.parse_i64(tokens[2]);
    return (width, height, i + 1);
}

fn process_image(raw: u8[:], out_w: i64, out_h: i64) -> ProcessedImage {
    let (in_w, in_h, offset) = parse_p6_header(raw);
    let in_count = in_w * in_h;
    let out_count = out_w * out_h;

    // Stage 1: Rec. 601 grayscale.
    var gray: f64[>..] = [];
    for idx in 0..in_count {
        let p = offset + idx * 3;
        let g = 0.299 * (raw[p] as f64) + 0.587 * (raw[p + 1] as f64) + 0.114 * (raw[p + 2] as f64);
        gray.push(g);
    }

    // Stage 2: Bilinear resize.
    var resized: f64[>..] = [];
    for dy in 0..out_h {
        let sy = if out_h > 1 { (dy as f64) * ((in_h - 1) as f64) / ((out_h - 1) as f64) } else { 0.0 };
        let y0 = math.floor(sy) as i64;
        let y1 = clamp_idx(y0 + 1, 0, in_h - 1);
        let fy = sy - (y0 as f64);
        for dx in 0..out_w {
            let sx = if out_w > 1 { (dx as f64) * ((in_w - 1) as f64) / ((out_w - 1) as f64) } else { 0.0 };
            let x0 = math.floor(sx) as i64;
            let x1 = clamp_idx(x0 + 1, 0, in_w - 1);
            let fx = sx - (x0 as f64);
            let v00 = gray[y0 * in_w + x0];
            let v10 = gray[y0 * in_w + x1];
            let v01 = gray[y1 * in_w + x0];
            let v11 = gray[y1 * in_w + x1];
            let blended = (1.0 - fx) * (1.0 - fy) * v00
                + fx * (1.0 - fy) * v10
                + (1.0 - fx) * fy * v01
                + fx * fy * v11;
            resized.push(blended);
        }
    }

    // Stage 3: 5x5 Gaussian blur (clamp-to-edge).
    let weights: f64[5] = [1.0, 4.0, 6.0, 4.0, 1.0];
    var blurred: f64[>..] = [];
    for y in 0..out_h {
        for x in 0..out_w {
            var acc: f64 = 0.0;
            for ky in -2..3 {
                let sy = clamp_idx(y + ky, 0, out_h - 1);
                let wy = weights[ky + 2];
                for kx in -2..3 {
                    let sx = clamp_idx(x + kx, 0, out_w - 1);
                    acc = acc + resized[sy * out_w + sx] * wy * weights[kx + 2];
                }
            }
            blurred.push(acc / 256.0);
        }
    }

    // Stage 4: 3x3 Sobel edge magnitude.
    var edges: f64[>..] = [];
    var min_v: f64 = 1e308;
    var max_v: f64 = -1e308;
    for y in 0..out_h {
        let ym1 = clamp_idx(y - 1, 0, out_h - 1) * out_w;
        let y0 = y * out_w;
        let yp1 = clamp_idx(y + 1, 0, out_h - 1) * out_w;
        for x in 0..out_w {
            let xm1 = clamp_idx(x - 1, 0, out_w - 1);
            let xp1 = clamp_idx(x + 1, 0, out_w - 1);
            let gx = -blurred[ym1 + xm1] + blurred[ym1 + xp1]
                - 2.0 * blurred[y0 + xm1] + 2.0 * blurred[y0 + xp1]
                - blurred[yp1 + xm1] + blurred[yp1 + xp1];
            let gy = -blurred[ym1 + xm1] - 2.0 * blurred[ym1 + x] - blurred[ym1 + xp1]
                + blurred[yp1 + xm1] + 2.0 * blurred[yp1 + x] + blurred[yp1 + xp1];
            let mag = math.sqrt(gx * gx + gy * gy);
            edges.push(mag);
            if mag < min_v { min_v = mag; }
            if mag > max_v { max_v = mag; }
        }
    }

    // Stage 5: Normalize to uint8 and assemble P5 PGM.
    let header = "P5\n" + fmt.i64_to_str(out_w) + " " + fmt.i64_to_str(out_h) + "\n255\n";
    var pgm_bytes: u8[>..] = [];
    for i in 0..header.len {
        pgm_bytes.push(header[i]);
    }

    let span = max_v - min_v;
    var min_byte: u8 = 255 as! u8;
    var max_byte: u8 = 0 as! u8;
    var sum: u64 = 0;

    for i in 0..out_count {
        var val: u8 = 0 as! u8;
        if span >= 1e-12 {
            let scaled = math.floor((edges[i] - min_v) * 255.0 / span + 0.5);
            if scaled <= 0.0 { val = 0 as! u8; }
            else if scaled >= 255.0 { val = 255 as! u8; }
            else { val = scaled as! u8; }
        }
        pgm_bytes.push(val);
        if val < min_byte { min_byte = val; }
        if val > max_byte { max_byte = val; }
        sum = sum + (val as u64);
    }

    let mean = (sum as f64) / (out_count as f64);
    return ProcessedImage { pgm_bytes, out_w, out_h, min_byte, max_byte, mean, sum };
}
