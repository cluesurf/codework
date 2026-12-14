# 08. Image processing

Flagship visual pipeline loading a binary RGB `P6` PPM image, applying five standardized numerical stages, and saving a binary grayscale `P5` PGM image.

## Command-line interface

```text
<program> <input_ppm> <output_pgm> <out_width> <out_height> [workers]
```

- `input_ppm`: path to a binary `P6` PPM file (`maxval = 255`).
- `output_pgm`: destination path for the binary `P5` PGM output file.
- `out_width`, `out_height`: positive integer target dimensions.
- `workers`: optional positive integer worker hint (default `1`).

## Standardized pipeline

1. **Load `P6` PPM**: parse magic `P6`, width `in_w`, height `in_h`, maxval `255` (skipping `#` comment lines in the header), then read `in_w * in_h * 3` raw RGB bytes.
2. **Rec. 601 grayscale (`f64`)**: `gray[y][x] = 0.299 * r + 0.587 * g + 0.114 * b`.
3. **Bilinear resize to `out_w x out_h` (`f64`)**:
   - `sx = out_w > 1 ? dx * (in_w - 1) / (out_w - 1) : 0.0`
   - `sy = out_h > 1 ? dy * (in_h - 1) / (out_h - 1) : 0.0`
   - `x0 = floor(sx)`, `x1 = min(x0 + 1, in_w - 1)`, `fx = sx - x0`
   - `y0 = floor(sy)`, `y1 = min(y0 + 1, in_h - 1)`, `fy = sy - y0`
   - Bilinear blend of the four neighbors.
4. **5x5 Gaussian blur (`f64`, clamp-to-edge border)**:
   - Weights `[[1,4,6,4,1],[4,16,24,16,4],[6,24,36,24,6],[4,16,24,16,4],[1,4,6,4,1]]` divided by `256.0`.
5. **3x3 Sobel edge magnitude (`f64`, clamp-to-edge border)**:
   - `gx = -p(-1,-1) + p(1,-1) - 2*p(-1,0) + 2*p(1,0) - p(-1,1) + p(1,1)`
   - `gy = -p(-1,-1) - 2*p(0,-1) - p(1,-1) + p(-1,1) + 2*p(0,1) + p(1,1)`
   - `mag = sqrt(gx * gx + gy * gy)`
6. **Normalize to `uint8` (`0..255`)**:
   - If `max_v - min_v < 1e-12`, emit `0`.
   - Otherwise `clamp(floor((mag - min_v) * 255.0 / (max_v - min_v) + 0.5), 0, 255)`.
7. **Save `P5` PGM**: write ASCII header `P5\n<out_w> <out_h>\n255\n` followed by `out_w * out_h` raw bytes to `<output_pgm>`.

## Required output

```text
dimensions <out_w>x<out_h> min <min_u8> max <max_u8> mean <mean_4dp> sum <pixel_sum>
```

## Validation rules

1. Output file must be a valid `P5` PGM of exact dimensions `out_w x out_h`.
2. Every pixel must be within `<= 1` intensity unit of the reference computation.
3. Stdout `min`, `max`, `mean`, and `sum` must match the saved `P5` pixel buffer exactly.
