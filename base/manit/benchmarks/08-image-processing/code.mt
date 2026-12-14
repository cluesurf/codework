// 08-image-processing in ManiT

use std::fmt;
use std::math;

struct P6Header {
    width: int,
    height: int,
    data_offset: int,
}

struct ImageOutput {
    pgm_bytes: [int],
    minimum_byte: int,
    maximum_byte: int,
    mean: f64,
    pixel_sum: int,
}

fn clamp_index(value: int, lower: int, upper: int) -> int {
    if value < lower { return lower; }
    if value > upper { return upper; }
    return value;
}

fn parse_p6_header(raw: &[int]) -> P6Header {
    let mut tokens: [str] = [];
    let mut index = 0;
    let length = raw.len();

    while tokens.len() < 4 && index < length {
        while index < length {
            let code = raw[index];
            if code != 32 && code != 9 && code != 10 && code != 13 { break; }
            index = index + 1;
        }
        if index < length && raw[index] == 35 {
            while index < length && raw[index] != 10 {
                index = index + 1;
            }
            continue;
        }
        let start = index;
        while index < length {
            let code = raw[index];
            if code == 32 || code == 9 || code == 10 || code == 13 || code == 35 { break; }
            index = index + 1;
        }
        if index > start {
            tokens.push(str::from_bytes(raw.slice(start, index)));
        }
    }

    return P6Header {
        width: fmt::parse_int(tokens[1]),
        height: fmt::parse_int(tokens[2]),
        data_offset: index + 1,
    };
}

fn process_image(raw: &[int], output_width: int, output_height: int) -> ImageOutput {
    let header = parse_p6_header(raw);
    let input_width = header.width;
    let input_height = header.height;
    let input_pixels = input_width * input_height;

    let mut grayscale: [f64] = [];
    let mut pixel = 0;
    while pixel < input_pixels {
        let base = header.data_offset + pixel * 3;
        let red = raw[base] as f64;
        let green = raw[base + 1] as f64;
        let blue = raw[base + 2] as f64;
        grayscale.push(0.299 * red + 0.587 * green + 0.114 * blue);
        pixel = pixel + 1;
    }

    let output_pixels = output_width * output_height;
    let mut resized: [f64] = [];
    let mut dy = 0;
    while dy < output_height {
        let sy = if output_height > 1 {
            (dy as f64) * ((input_height - 1) as f64) / ((output_height - 1) as f64)
        } else {
            0.0
        };
        let y0 = math::floor(sy) as int;
        let y1 = clamp_index(y0 + 1, 0, input_height - 1);
        let fy = sy - (y0 as f64);

        let mut dx = 0;
        while dx < output_width {
            let sx = if output_width > 1 {
                (dx as f64) * ((input_width - 1) as f64) / ((output_width - 1) as f64)
            } else {
                0.0
            };
            let x0 = math::floor(sx) as int;
            let x1 = clamp_index(x0 + 1, 0, input_width - 1);
            let fx = sx - (x0 as f64);

            let top = grayscale[y0 * input_width + x0] * (1.0 - fx)
                + grayscale[y0 * input_width + x1] * fx;
            let bottom = grayscale[y1 * input_width + x0] * (1.0 - fx)
                + grayscale[y1 * input_width + x1] * fx;
            resized.push(top * (1.0 - fy) + bottom * fy);
            dx = dx + 1;
        }
        dy = dy + 1;
    }

    let weights: [f64] = [1.0, 4.0, 6.0, 4.0, 1.0];
    let mut blurred: [f64] = [];
    let mut y = 0;
    while y < output_height {
        let mut x = 0;
        while x < output_width {
            let mut total: f64 = 0.0;
            let mut ky = -2;
            while ky <= 2 {
                let sample_y = clamp_index(y + ky, 0, output_height - 1);
                let wy = weights[ky + 2];
                let mut kx = -2;
                while kx <= 2 {
                    let sample_x = clamp_index(x + kx, 0, output_width - 1);
                    total = total + resized[sample_y * output_width + sample_x] * wy * weights[kx + 2];
                    kx = kx + 1;
                }
                ky = ky + 1;
            }
            blurred.push(total / 256.0);
            x = x + 1;
        }
        y = y + 1;
    }

    let mut magnitudes: [f64] = [];
    let mut minimum_mag: f64 = 1.0e300;
    let mut maximum_mag: f64 = -1.0e300;
    y = 0;
    while y < output_height {
        let ym1 = clamp_index(y - 1, 0, output_height - 1);
        let yp1 = clamp_index(y + 1, 0, output_height - 1);
        let mut x = 0;
        while x < output_width {
            let xm1 = clamp_index(x - 1, 0, output_width - 1);
            let xp1 = clamp_index(x + 1, 0, output_width - 1);

            let tl = blurred[ym1 * output_width + xm1];
            let tc = blurred[ym1 * output_width + x];
            let tr = blurred[ym1 * output_width + xp1];
            let ml = blurred[y * output_width + xm1];
            let mr = blurred[y * output_width + xp1];
            let bl = blurred[yp1 * output_width + xm1];
            let bc = blurred[yp1 * output_width + x];
            let br = blurred[yp1 * output_width + xp1];

            let gx = -tl + tr - 2.0 * ml + 2.0 * mr - bl + br;
            let gy = -tl - 2.0 * tc - tr + bl + 2.0 * bc + br;
            let magnitude = math::sqrt(gx * gx + gy * gy);
            magnitudes.push(magnitude);
            if magnitude < minimum_mag { minimum_mag = magnitude; }
            if magnitude > maximum_mag { maximum_mag = magnitude; }
            x = x + 1;
        }
        y = y + 1;
    }

    let header_text = "P5\n" + fmt::int_to_str(output_width) + " " + fmt::int_to_str(output_height) + "\n255\n";
    let mut pgm_bytes: [int] = header_text.bytes();
    let span = maximum_mag - minimum_mag;
    let mut minimum_byte = 255;
    let mut maximum_byte = 0;
    let mut pixel_sum = 0;
    let mut index = 0;

    while index < output_pixels {
        let mut value = 0;
        if span >= 1.0e-12 {
            let scaled = math::floor((magnitudes[index] - minimum_mag) * 255.0 / span + 0.5) as int;
            value = clamp_index(scaled, 0, 255);
        }
        pgm_bytes.push(value);
        if value < minimum_byte { minimum_byte = value; }
        if value > maximum_byte { maximum_byte = value; }
        pixel_sum = pixel_sum + value;
        index = index + 1;
    }

    let mean = if output_pixels > 0 { (pixel_sum as f64) / (output_pixels as f64) } else { 0.0 };
    return ImageOutput {
        pgm_bytes: pgm_bytes,
        minimum_byte: minimum_byte,
        maximum_byte: maximum_byte,
        mean: mean,
        pixel_sum: pixel_sum,
    };
}
