def clamp_i64 (v: i64) (lo: i64) (hi: i64) : i64 =
  i64.max lo (i64.min hi v)

def gauss_weight (k: i64) : f64 =
  if k == 0 || k == 4 then 1.0
  else if k == 1 || k == 3 then 4.0
  else 6.0

def process_image [in_h][in_w] (rgb: [in_h][in_w][3]u8) (out_w: i64) (out_h: i64) : ([out_h][out_w]u8, u8, u8, f64, i64) =
  let gray : [in_h][in_w]f64 =
    map (\row ->
           map (\px ->
                  let r = f64.u8 px[0]
                  let g = f64.u8 px[1]
                  let b = f64.u8 px[2]
                  in 0.299 * r + 0.587 * g + 0.114 * b)
               row)
        rgb
  let in_wf = f64.i64 (in_w - 1)
  let in_hf = f64.i64 (in_h - 1)
  let out_wf = f64.i64 (out_w - 1)
  let out_hf = f64.i64 (out_h - 1)
  let resized : [out_h][out_w]f64 =
    tabulate_2d out_h out_w (\dy dx ->
      let sy = if out_h > 1 then f64.i64 dy * in_hf / out_hf else 0.0
      let sx = if out_w > 1 then f64.i64 dx * in_wf / out_wf else 0.0
      let y0 = i64.f64 (f64.floor sy)
      let x0 = i64.f64 (f64.floor sx)
      let y1 = i64.min (y0 + 1) (in_h - 1)
      let x1 = i64.min (x0 + 1) (in_w - 1)
      let fy = sy - f64.i64 y0
      let fx = sx - f64.i64 x0
      let v00 = gray[y0, x0]
      let v10 = gray[y0, x1]
      let v01 = gray[y1, x0]
      let v11 = gray[y1, x1]
      in (1.0 - fx) * (1.0 - fy) * v00 +
         fx * (1.0 - fy) * v10 +
         (1.0 - fx) * fy * v01 +
         fx * fy * v11)
  let max_x = out_w - 1
  let max_y = out_h - 1
  let blurred : [out_h][out_w]f64 =
    tabulate_2d out_h out_w (\y x ->
      let acc =
        loop sum_y = 0.0 for kyi < 5i64 do
          let sy = clamp_i64 (y + kyi - 2) 0 max_y
          let wy = gauss_weight kyi
          let row_sum =
            loop sum_x = 0.0 for kxi < 5i64 do
              let sx = clamp_i64 (x + kxi - 2) 0 max_x
              in sum_x + resized[sy, sx] * wy * gauss_weight kxi
          in sum_y + row_sum
      in acc / 256.0)
  let edges : [out_h][out_w]f64 =
    tabulate_2d out_h out_w (\y x ->
      let ym1 = clamp_i64 (y - 1) 0 max_y
      let yp1 = clamp_i64 (y + 1) 0 max_y
      let xm1 = clamp_i64 (x - 1) 0 max_x
      let xp1 = clamp_i64 (x + 1) 0 max_x
      let gx =
        -blurred[ym1, xm1] + blurred[ym1, xp1] -
        2.0 * blurred[y, xm1] + 2.0 * blurred[y, xp1] -
        blurred[yp1, xm1] + blurred[yp1, xp1]
      let gy =
        -blurred[ym1, xm1] - 2.0 * blurred[ym1, x] - blurred[ym1, xp1] +
        blurred[yp1, xm1] + 2.0 * blurred[yp1, x] + blurred[yp1, xp1]
      in f64.sqrt (gx * gx + gy * gy))
  let flat_edges = flatten edges
  let min_v = reduce f64.min 1.0e308 flat_edges
  let max_v = reduce f64.max (-1.0e308) flat_edges
  let span = max_v - min_v
  let out_pixels : [out_h][out_w]u8 =
    map (\row ->
           map (\mag ->
                  if span < 1.0e-12
                  then 0u8
                  else
                    let scaled = i64.f64 (f64.floor ((mag - min_v) * 255.0 / span + 0.5))
                    in u8.i64 (clamp_i64 scaled 0 255))
               row)
        edges
  let flat_out = flatten out_pixels
  let min_u8 = reduce u8.min 255u8 flat_out
  let max_u8 = reduce u8.max 0u8 flat_out
  let pixel_sum = reduce (+) 0i64 (map i64.u8 flat_out)
  let mean_val = f64.i64 pixel_sum / f64.i64 (out_w * out_h)
  in (out_pixels, min_u8, max_u8, mean_val, pixel_sum)
