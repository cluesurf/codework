use std::env;
use std::fs;
use std::process;
use std::thread;

fn clamp_usize(v: isize, lo: isize, hi: isize) -> usize {
    if v < lo {
        lo as usize
    } else if v > hi {
        hi as usize
    } else {
        v as usize
    }
}

fn parse_p6_header(buf: &[u8]) -> (usize, usize, usize) {
    let mut i = 0usize;
    let mut tokens: Vec<&[u8]> = Vec::with_capacity(4);
    while tokens.len() < 4 && i < buf.len() {
        while i < buf.len() && matches!(buf[i], b' ' | b'\t' | b'\n' | b'\r') {
            i += 1;
        }
        if i < buf.len() && buf[i] == b'#' {
            while i < buf.len() && buf[i] != b'\n' {
                i += 1;
            }
            continue;
        }
        let start = i;
        while i < buf.len() && !matches!(buf[i], b' ' | b'\t' | b'\n' | b'\r' | b'#') {
            i += 1;
        }
        if i > start {
            tokens.push(&buf[start..i]);
        }
    }

    if tokens.len() < 4 || tokens[0] != b"P6" {
        eprintln!("Invalid P6 PPM header");
        process::exit(1);
    }

    let width: usize = std::str::from_utf8(tokens[1]).unwrap().parse().unwrap();
    let height: usize = std::str::from_utf8(tokens[2]).unwrap().parse().unwrap();
    let maxval: usize = std::str::from_utf8(tokens[3]).unwrap().parse().unwrap();
    if maxval != 255 {
        eprintln!("Unsupported maxval: {}", maxval);
        process::exit(1);
    }

    (width, height, i + 1)
}

fn main() {
    let mut args = env::args().skip(1);
    let input_path = args.next().unwrap_or_else(|| {
        eprintln!("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
        process::exit(1);
    });
    let output_path = args.next().unwrap_or_else(|| process::exit(1));
    let out_w: usize = args.next().and_then(|s| s.parse().ok()).unwrap_or_else(|| process::exit(1));
    let out_h: usize = args.next().and_then(|s| s.parse().ok()).unwrap_or_else(|| process::exit(1));
    let workers: usize = args
        .next()
        .and_then(|s| s.parse().ok())
        .unwrap_or(1)
        .max(1);

    let raw = fs::read(&input_path).unwrap_or_else(|e| {
        eprintln!("Failed to read {}: {}", input_path, e);
        process::exit(1);
    });

    let (in_w, in_h, data_offset) = parse_p6_header(&raw);
    let in_count = in_w * in_h;
    if raw.len() < data_offset + in_count * 3 {
        eprintln!("Truncated P6 pixel payload");
        process::exit(1);
    }

    let mut gray = vec![0.0_f64; in_count];
    for i in 0..in_count {
        let p = data_offset + i * 3;
        gray[i] = 0.299 * (raw[p] as f64)
            + 0.587 * (raw[p + 1] as f64)
            + 0.114 * (raw[p + 2] as f64);
    }

    let out_count = out_w * out_h;
    let thread_count = workers.min(out_h).max(1);
    let rows_per_chunk = (out_h + thread_count - 1) / thread_count;

    let mut resized = vec![0.0_f64; out_count];
    let gray_ref = &gray;
    thread::scope(|scope| {
        for (chunk_idx, out_chunk) in resized.chunks_mut(rows_per_chunk * out_w).enumerate() {
            let y_start = chunk_idx * rows_per_chunk;
            scope.spawn(move || {
                let rows = out_chunk.len() / out_w;
                for local_y in 0..rows {
                    let dy = y_start + local_y;
                    let sy = if out_h > 1 {
                        (dy as f64) * ((in_h - 1) as f64) / ((out_h - 1) as f64)
                    } else {
                        0.0
                    };
                    let y0 = sy.floor() as usize;
                    let y1 = (y0 + 1).min(in_h - 1);
                    let fy = sy - (y0 as f64);
                    let row_out = &mut out_chunk[local_y * out_w..(local_y + 1) * out_w];
                    for dx in 0..out_w {
                        let sx = if out_w > 1 {
                            (dx as f64) * ((in_w - 1) as f64) / ((out_w - 1) as f64)
                        } else {
                            0.0
                        };
                        let x0 = sx.floor() as usize;
                        let x1 = (x0 + 1).min(in_w - 1);
                        let fx = sx - (x0 as f64);
                        let v00 = gray_ref[y0 * in_w + x0];
                        let v10 = gray_ref[y0 * in_w + x1];
                        let v01 = gray_ref[y1 * in_w + x0];
                        let v11 = gray_ref[y1 * in_w + x1];
                        row_out[dx] = (1.0 - fx) * (1.0 - fy) * v00
                            + fx * (1.0 - fy) * v10
                            + (1.0 - fx) * fy * v01
                            + fx * fy * v11;
                    }
                }
            });
        }
    });

    let weights: [f64; 5] = [1.0, 4.0, 6.0, 4.0, 1.0];
    let mut blurred = vec![0.0_f64; out_count];
    let resized_ref = &resized;
    let max_x = (out_w - 1) as isize;
    let max_y = (out_h - 1) as isize;

    thread::scope(|scope| {
        for (chunk_idx, out_chunk) in blurred.chunks_mut(rows_per_chunk * out_w).enumerate() {
            let y_start = chunk_idx * rows_per_chunk;
            scope.spawn(move || {
                let rows = out_chunk.len() / out_w;
                for local_y in 0..rows {
                    let y = (y_start + local_y) as isize;
                    let row_out = &mut out_chunk[local_y * out_w..(local_y + 1) * out_w];
                    for x in 0..out_w {
                        let xi = x as isize;
                        let mut acc = 0.0_f64;
                        for ky in -2isize..=2isize {
                            let sy = clamp_usize(y + ky, 0, max_y);
                            let wy = weights[(ky + 2) as usize];
                            let src_row = &resized_ref[sy * out_w..(sy + 1) * out_w];
                            for kx in -2isize..=2isize {
                                let sx = clamp_usize(xi + kx, 0, max_x);
                                acc += src_row[sx] * wy * weights[(kx + 2) as usize];
                            }
                        }
                        row_out[x] = acc / 256.0;
                    }
                }
            });
        }
    });

    let mut edges = vec![0.0_f64; out_count];
    let blurred_ref = &blurred;
    let extrema: Vec<(f64, f64)> = thread::scope(|scope| {
        let mut handles = Vec::new();
        for (chunk_idx, out_chunk) in edges.chunks_mut(rows_per_chunk * out_w).enumerate() {
            let y_start = chunk_idx * rows_per_chunk;
            handles.push(scope.spawn(move || {
                let rows = out_chunk.len() / out_w;
                let mut local_min = f64::INFINITY;
                let mut local_max = f64::NEG_INFINITY;
                for local_y in 0..rows {
                    let y = (y_start + local_y) as isize;
                    let ym1 = clamp_usize(y - 1, 0, max_y) * out_w;
                    let y0 = (y as usize) * out_w;
                    let yp1 = clamp_usize(y + 1, 0, max_y) * out_w;
                    let row_out = &mut out_chunk[local_y * out_w..(local_y + 1) * out_w];
                    for x in 0..out_w {
                        let xi = x as isize;
                        let xm1 = clamp_usize(xi - 1, 0, max_x);
                        let xp1 = clamp_usize(xi + 1, 0, max_x);
                        let gx = -blurred_ref[ym1 + xm1] + blurred_ref[ym1 + xp1]
                            - 2.0 * blurred_ref[y0 + xm1]
                            + 2.0 * blurred_ref[y0 + xp1]
                            - blurred_ref[yp1 + xm1]
                            + blurred_ref[yp1 + xp1];
                        let gy = -blurred_ref[ym1 + xm1]
                            - 2.0 * blurred_ref[ym1 + x]
                            - blurred_ref[ym1 + xp1]
                            + blurred_ref[yp1 + xm1]
                            + 2.0 * blurred_ref[yp1 + x]
                            + blurred_ref[yp1 + xp1];
                        let mag = gx.hypot(gy);
                        row_out[x] = mag;
                        if mag < local_min {
                            local_min = mag;
                        }
                        if mag > local_max {
                            local_max = mag;
                        }
                    }
                }
                (local_min, local_max)
            }));
        }
        handles.into_iter().map(|h| h.join().unwrap()).collect()
    });

    let mut min_v = f64::INFINITY;
    let mut max_v = f64::NEG_INFINITY;
    for (lmin, lmax) in extrema {
        if lmin < min_v {
            min_v = lmin;
        }
        if lmax > max_v {
            max_v = lmax;
        }
    }

    let span = max_v - min_v;
    let mut pixels = vec![0u8; out_count];
    let mut min_byte: u8 = 255;
    let mut max_byte: u8 = 0;
    let mut sum: u64 = 0;

    for i in 0..out_count {
        let val: u8 = if span < 1e-12 {
            0
        } else {
            let scaled = ((edges[i] - min_v) * 255.0 / span + 0.5).floor();
            if scaled < 0.0 {
                0
            } else if scaled > 255.0 {
                255
            } else {
                scaled as u8
            }
        };
        pixels[i] = val;
        if val < min_byte {
            min_byte = val;
        }
        if val > max_byte {
            max_byte = val;
        }
        sum += val as u64;
    }

    let header = format!("P5\n{} {}\n255\n", out_w, out_h);
    let mut file_buf = Vec::with_capacity(header.len() + pixels.len());
    file_buf.extend_from_slice(header.as_bytes());
    file_buf.extend_from_slice(&pixels);
    fs::write(&output_path, &file_buf).unwrap_or_else(|e| {
        eprintln!("Failed to write {}: {}", output_path, e);
        process::exit(1);
    });

    let mean = (sum as f64) / (out_count as f64);
    println!(
        "dimensions {}x{} min {} max {} mean {:.4} sum {}",
        out_w, out_h, min_byte, max_byte, mean, sum
    );
}
