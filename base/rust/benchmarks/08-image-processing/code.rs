use std::thread;

pub struct ProcessedImage {
    pub pgm_bytes: Vec<u8>,
    pub width: usize,
    pub height: usize,
    pub min_byte: u8,
    pub max_byte: u8,
    pub mean: f64,
    pub sum: u64,
}

fn clamp_usize(v: isize, lo: isize, hi: isize) -> usize {
    if v < lo {
        lo as usize
    } else if v > hi {
        hi as usize
    } else {
        v as usize
    }
}

pub fn parse_p6_header(buf: &[u8]) -> Result<(usize, usize, usize), String> {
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
        return Err("Invalid P6 PPM header".to_string());
    }

    let parse_dim = |tok: &[u8], label: &str| -> Result<usize, String> {
        std::str::from_utf8(tok)
            .map_err(|_| format!("Invalid {} in P6 header", label))?
            .parse::<usize>()
            .map_err(|_| format!("Invalid {} in P6 header", label))
    };

    let width = parse_dim(tokens[1], "width")?;
    let height = parse_dim(tokens[2], "height")?;
    let maxval = parse_dim(tokens[3], "maxval")?;
    if width == 0 || height == 0 {
        return Err("Invalid P6 image dimensions".to_string());
    }
    if maxval != 255 {
        return Err(format!("Unsupported maxval: {}", maxval));
    }

    Ok((width, height, i + 1))
}

fn resize_rows(
    y_start: usize,
    gray: &[f64],
    in_w: usize,
    in_h: usize,
    out_chunk: &mut [f64],
    out_w: usize,
    out_h: usize,
) {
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
            let v00 = gray[y0 * in_w + x0];
            let v10 = gray[y0 * in_w + x1];
            let v01 = gray[y1 * in_w + x0];
            let v11 = gray[y1 * in_w + x1];
            row_out[dx] = (1.0 - fx) * (1.0 - fy) * v00
                + fx * (1.0 - fy) * v10
                + (1.0 - fx) * fy * v01
                + fx * fy * v11;
        }
    }
}

fn blur_rows(
    y_start: usize,
    resized: &[f64],
    out_chunk: &mut [f64],
    out_w: usize,
    out_h: usize,
) {
    const WEIGHTS: [f64; 5] = [1.0, 4.0, 6.0, 4.0, 1.0];
    let max_x = (out_w - 1) as isize;
    let max_y = (out_h - 1) as isize;
    let rows = out_chunk.len() / out_w;
    for local_y in 0..rows {
        let y = (y_start + local_y) as isize;
        let row_out = &mut out_chunk[local_y * out_w..(local_y + 1) * out_w];
        for x in 0..out_w {
            let xi = x as isize;
            let mut acc = 0.0_f64;
            for ky in -2isize..=2isize {
                let sy = clamp_usize(y + ky, 0, max_y);
                let wy = WEIGHTS[(ky + 2) as usize];
                let src_row = &resized[sy * out_w..(sy + 1) * out_w];
                for kx in -2isize..=2isize {
                    let sx = clamp_usize(xi + kx, 0, max_x);
                    acc += src_row[sx] * wy * WEIGHTS[(kx + 2) as usize];
                }
            }
            row_out[x] = acc / 256.0;
        }
    }
}

fn sobel_rows(
    y_start: usize,
    blurred: &[f64],
    out_chunk: &mut [f64],
    out_w: usize,
    out_h: usize,
) -> (f64, f64) {
    let max_x = (out_w - 1) as isize;
    let max_y = (out_h - 1) as isize;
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
            let gx = -blurred[ym1 + xm1] + blurred[ym1 + xp1]
                - 2.0 * blurred[y0 + xm1]
                + 2.0 * blurred[y0 + xp1]
                - blurred[yp1 + xm1]
                + blurred[yp1 + xp1];
            let gy = -blurred[ym1 + xm1]
                - 2.0 * blurred[ym1 + x]
                - blurred[ym1 + xp1]
                + blurred[yp1 + xm1]
                + 2.0 * blurred[yp1 + x]
                + blurred[yp1 + xp1];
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
}

pub fn process_image(
    raw: &[u8],
    out_w: usize,
    out_h: usize,
    workers: usize,
) -> Result<ProcessedImage, String> {
    if out_w == 0 || out_h == 0 {
        return Err("Invalid output dimensions".to_string());
    }
    let out_count = out_w
        .checked_mul(out_h)
        .ok_or_else(|| "Output dimensions overflow".to_string())?;

    let (in_w, in_h, data_offset) = parse_p6_header(raw)?;
    let in_count = in_w
        .checked_mul(in_h)
        .ok_or_else(|| "Input dimensions overflow".to_string())?;
    let required_bytes = in_count
        .checked_mul(3)
        .and_then(|bytes| data_offset.checked_add(bytes))
        .ok_or_else(|| "Truncated P6 pixel payload".to_string())?;
    if raw.len() < required_bytes {
        return Err("Truncated P6 pixel payload".to_string());
    }

    let mut gray = vec![0.0_f64; in_count];
    for i in 0..in_count {
        let p = data_offset + i * 3;
        gray[i] = 0.299 * (raw[p] as f64)
            + 0.587 * (raw[p + 1] as f64)
            + 0.114 * (raw[p + 2] as f64);
    }

    let thread_count = workers.min(out_h).max(1);
    let rows_per_chunk = (out_h + thread_count - 1) / thread_count;

    let mut resized = vec![0.0_f64; out_count];
    if thread_count <= 1 {
        resize_rows(0, &gray, in_w, in_h, &mut resized, out_w, out_h);
    } else {
        let gray_ref = &gray;
        thread::scope(|scope| {
            for (chunk_idx, out_chunk) in resized.chunks_mut(rows_per_chunk * out_w).enumerate() {
                let y_start = chunk_idx * rows_per_chunk;
                scope.spawn(move || {
                    resize_rows(y_start, gray_ref, in_w, in_h, out_chunk, out_w, out_h);
                });
            }
        });
    }

    let mut blurred = vec![0.0_f64; out_count];
    if thread_count <= 1 {
        blur_rows(0, &resized, &mut blurred, out_w, out_h);
    } else {
        let resized_ref = &resized;
        thread::scope(|scope| {
            for (chunk_idx, out_chunk) in blurred.chunks_mut(rows_per_chunk * out_w).enumerate() {
                let y_start = chunk_idx * rows_per_chunk;
                scope.spawn(move || {
                    blur_rows(y_start, resized_ref, out_chunk, out_w, out_h);
                });
            }
        });
    }

    let mut edges = vec![0.0_f64; out_count];
    let (min_v, max_v) = if thread_count <= 1 {
        sobel_rows(0, &blurred, &mut edges, out_w, out_h)
    } else {
        let blurred_ref = &blurred;
        let extrema: Vec<(f64, f64)> = thread::scope(|scope| {
            let mut handles = Vec::new();
            for (chunk_idx, out_chunk) in edges.chunks_mut(rows_per_chunk * out_w).enumerate() {
                let y_start = chunk_idx * rows_per_chunk;
                handles.push(scope.spawn(move || {
                    sobel_rows(y_start, blurred_ref, out_chunk, out_w, out_h)
                }));
            }
            handles.into_iter().map(|h| h.join().unwrap()).collect()
        });

        let mut min_val = f64::INFINITY;
        let mut max_val = f64::NEG_INFINITY;
        for (lmin, lmax) in extrema {
            if lmin < min_val {
                min_val = lmin;
            }
            if lmax > max_val {
                max_val = lmax;
            }
        }
        (min_val, max_val)
    };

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

    let mean = (sum as f64) / (out_count as f64);
    Ok(ProcessedImage {
        pgm_bytes: file_buf,
        width: out_w,
        height: out_h,
        min_byte,
        max_byte,
        mean,
        sum,
    })
}
