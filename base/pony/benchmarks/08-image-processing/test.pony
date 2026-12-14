use "files"

actor Main
  new create(env: Env) =>
    let input_path: String =
      try
        env.args(1)?
      else
        env.err.print("Usage: test <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
        env.exitcode(1)
        return
      end
    let output_path: String =
      try
        env.args(2)?
      else
        env.err.print("Usage: test <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
        env.exitcode(1)
        return
      end
    let out_w: USize =
      try
        env.args(3)?.usize()?
      else
        env.err.print("Invalid out_width")
        env.exitcode(1)
        return
      end
    let out_h: USize =
      try
        env.args(4)?.usize()?
      else
        env.err.print("Invalid out_height")
        env.exitcode(1)
        return
      end

    let raw: Array[U8] val =
      match OpenFile(FilePath(FileAuth(env.root), input_path))
      | let file: File =>
        let buf = file.read(file.size())
        file.dispose()
        consume buf
      else
        env.err.print("Failed to open input PPM: " + input_path)
        env.exitcode(1)
        return
      end

    match ImagePipeline.process(raw, out_w, out_h)
    | let err: String =>
      env.err.print(err)
      env.exitcode(1)
    | let res: ImageResult =>
      match CreateFile(FilePath(FileAuth(env.root), output_path))
      | let out_file: File =>
        out_file.set_length(0)
        out_file.write(res.header)
        out_file.write(res.pixels)
        out_file.dispose()
      else
        env.err.print("Failed to create output PGM: " + output_path)
        env.exitcode(1)
        return
      end

      env.out.print(
        "dimensions " + res.width.string() + "x" + res.height.string() +
        " min " + res.min_u8.string() +
        " max " + res.max_u8.string() +
        " mean " + _fmt_fixed(res.mean, 4) +
        " sum " + res.pixel_sum.string()
      )
    end

  fun _fmt_fixed(x: F64, decimals: USize): String =>
    let neg = x < 0.0
    var factor_u64: U64 = 1
    var d: USize = 0
    while d < decimals do
      factor_u64 = factor_u64 * 10
      d = d + 1
    end
    let factor_f = factor_u64.f64()
    let abs_x = x.abs()
    let whole_f = abs_x.floor()
    var whole = whole_f.u64()
    var frac = ((abs_x - whole_f) * factor_f).round().u64()
    if frac >= factor_u64 then
      whole = whole + 1
      frac = frac - factor_u64
    end
    let out = recover iso String(32) end
    if neg and ((whole > 0) or (frac > 0)) then
      out.push('-')
    end
    out.append(whole.string())
    if decimals > 0 then
      out.push('.')
      let frac_str = frac.string()
      var pad: USize = frac_str.size()
      while pad < decimals do
        out.push('0')
        pad = pad + 1
      end
      out.append(frac_str)
    end
    consume out
