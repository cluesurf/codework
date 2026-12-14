class val ImageResult
  let header: String
  let pixels: Array[U8] val
  let width: USize
  let height: USize
  let min_u8: U64
  let max_u8: U64
  let mean: F64
  let pixel_sum: U64

  new val create(
    header': String,
    pixels': Array[U8] val,
    width': USize,
    height': USize,
    min_u8': U64,
    max_u8': U64,
    mean': F64,
    pixel_sum': U64
  ) =>
    header = header'
    pixels = pixels'
    width = width'
    height = height'
    min_u8 = min_u8'
    max_u8 = max_u8'
    mean = mean'
    pixel_sum = pixel_sum'

primitive ImagePipeline
  fun process(raw: Array[U8] val, out_w: USize, out_h: USize): (ImageResult | String) =>
    (let in_w, let in_h, let data_offset) =
      match _parse_p6_header(raw)
      | (let w: USize, let h: USize, let off: USize) => (w, h, off)
      else
        return "Invalid P6 PPM header"
      end

    let in_count = in_w * in_h
    let gray = Array[F64].init(0.0, in_count)
    try
      var i: USize = 0
      while i < in_count do
        let p = data_offset + (i * 3)
        let r = raw(p)?.f64()
        let g = raw(p + 1)?.f64()
        let b = raw(p + 2)?.f64()
        gray(i)? = (0.299 * r) + (0.587 * g) + (0.114 * b)
        i = i + 1
      end
    else
      return "Truncated P6 pixel data"
    end

    let out_count = out_w * out_h
    let resized = Array[F64].init(0.0, out_count)
    try
      var dy: USize = 0
      while dy < out_h do
        let sy: F64 =
          if out_h > 1 then
            (dy.f64() * (in_h - 1).f64()) / (out_h - 1).f64()
          else
            0.0
          end
        let y0 = sy.floor().usize()
        let y1 = (y0 + 1).min(in_h - 1)
        let fy = sy - y0.f64()
        let fy1 = 1.0 - fy

        var dx: USize = 0
        while dx < out_w do
          let sx: F64 =
            if out_w > 1 then
              (dx.f64() * (in_w - 1).f64()) / (out_w - 1).f64()
            else
              0.0
            end
          let x0 = sx.floor().usize()
          let x1 = (x0 + 1).min(in_w - 1)
          let fx = sx - x0.f64()
          let fx1 = 1.0 - fx

          let v00 = gray((y0 * in_w) + x0)?
          let v10 = gray((y0 * in_w) + x1)?
          let v01 = gray((y1 * in_w) + x0)?
          let v11 = gray((y1 * in_w) + x1)?
          resized((dy * out_w) + dx)? =
            (fx1 * fy1 * v00) + (fx * fy1 * v10) + (fx1 * fy * v01) + (fx * fy * v11)
          dx = dx + 1
        end
        dy = dy + 1
      end

      let weights: Array[F64] = [1.0; 4.0; 6.0; 4.0; 1.0]
      let blurred = Array[F64].init(0.0, out_count)
      var y: USize = 0
      while y < out_h do
        var x: USize = 0
        while x < out_w do
          var acc: F64 = 0.0
          var ky: ISize = -2
          while ky <= 2 do
            let sy = _clamp_isize(y.isize() + ky, 0, (out_h - 1).isize()).usize()
            let wy = weights((ky + 2).usize())?
            let srow = sy * out_w
            var kx: ISize = -2
            while kx <= 2 do
              let sx = _clamp_isize(x.isize() + kx, 0, (out_w - 1).isize()).usize()
              acc = acc + (resized(srow + sx)? * wy * weights((kx + 2).usize())?)
              kx = kx + 1
            end
            ky = ky + 1
          end
          blurred((y * out_w) + x)? = acc / 256.0
          x = x + 1
        end
        y = y + 1
      end

      let edges = Array[F64].init(0.0, out_count)
      var min_v: F64 = F64.max_value()
      var max_v: F64 = -F64.max_value()
      y = 0
      while y < out_h do
        let ym1 = _clamp_isize(y.isize() - 1, 0, (out_h - 1).isize()).usize() * out_w
        let y0 = y * out_w
        let yp1 = _clamp_isize(y.isize() + 1, 0, (out_h - 1).isize()).usize() * out_w
        var x: USize = 0
        while x < out_w do
          let xm1 = _clamp_isize(x.isize() - 1, 0, (out_w - 1).isize()).usize()
          let xp1 = _clamp_isize(x.isize() + 1, 0, (out_w - 1).isize()).usize()

          let p00 = blurred(ym1 + xm1)?
          let p10 = blurred(ym1 + x)?
          let p20 = blurred(ym1 + xp1)?
          let p01 = blurred(y0 + xm1)?
          let p21 = blurred(y0 + xp1)?
          let p02 = blurred(yp1 + xm1)?
          let p12 = blurred(yp1 + x)?
          let p22 = blurred(yp1 + xp1)?

          let gx = (p20 - p00) + (2.0 * (p21 - p01)) + (p22 - p02)
          let gy = (p02 - p00) + (2.0 * (p12 - p10)) + (p22 - p20)
          let mag = ((gx * gx) + (gy * gy)).sqrt()
          edges(y0 + x)? = mag
          if mag < min_v then min_v = mag end
          if mag > max_v then max_v = mag end
          x = x + 1
        end
        y = y + 1
      end

      let pixels_out = recover iso Array[U8].init(0, out_count) end
      let span = max_v - min_v
      var min_u8: U64 = 255
      var max_u8: U64 = 0
      var pixel_sum: U64 = 0

      if span < 1e-12 then
        min_u8 = 0
        max_u8 = 0
      else
        var i: USize = 0
        while i < out_count do
          let scaled = ((((edges(i)? - min_v) * 255.0) / span) + 0.5).floor().isize()
          let clamped = _clamp_isize(scaled, 0, 255).u8()
          pixels_out(i)? = clamped
          let cu64 = clamped.u64()
          if cu64 < min_u8 then min_u8 = cu64 end
          if cu64 > max_u8 then max_u8 = cu64 end
          pixel_sum = pixel_sum + cu64
          i = i + 1
        end
      end

      let header: String = "P5\n" + out_w.string() + " " + out_h.string() + "\n255\n"
      let mean = pixel_sum.f64() / out_count.f64()
      ImageResult(header, consume pixels_out, out_w, out_h, min_u8, max_u8, mean, pixel_sum)
    else
      "Image processing index error"
    end

  fun _clamp_isize(v: ISize, lo: ISize, hi: ISize): ISize =>
    if v < lo then
      lo
    elseif v > hi then
      hi
    else
      v
    end

  fun _parse_p6_header(raw: Array[U8] val): ((USize, USize, USize) | None) =>
    let len = raw.size()
    var i: USize = 0
    let tokens = Array[String](4)
    try
      while (tokens.size() < 4) and (i < len) do
        while (i < len) and _is_pnm_space(raw(i)?) do
          i = i + 1
        end
        if (i < len) and (raw(i)? == '#') then
          while (i < len) and (raw(i)? != '\n') do
            i = i + 1
          end
          continue
        end
        let buf = String(16)
        while (i < len) and (not _is_pnm_space(raw(i)?)) and (raw(i)? != '#') do
          buf.push(raw(i)?)
          i = i + 1
        end
        if buf.size() > 0 then
          tokens.push(buf.clone())
        end
      end
      if (tokens.size() < 4) or (tokens(0)? != "P6") then
        return None
      end
      let in_w = tokens(1)?.usize()?
      let in_h = tokens(2)?.usize()?
      let maxval = tokens(3)?.usize()?
      if maxval != 255 then
        return None
      end
      (in_w, in_h, i + 1)
    else
      None
    end

  fun _is_pnm_space(b: U8): Bool =>
    (b == ' ') or (b == '\t') or (b == '\n') or (b == '\r')
