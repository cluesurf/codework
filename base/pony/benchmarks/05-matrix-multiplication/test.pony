use "files"

actor Main
  new create(env: Env) =>
    let input_path =
      try
        env.args(1)?
      else
        env.err.print("Usage: test <input_file>")
        env.exitcode(1)
        return
      end

    let data: Array[U8] val =
      match OpenFile(FilePath(FileAuth(env.root), input_path))
      | let file: File =>
        let buf = file.read(file.size())
        file.dispose()
        consume buf
      else
        env.err.print("Failed to open input file: " + input_path)
        env.exitcode(1)
        return
      end

    let tokens = _tokenize_whitespace(data)
    if tokens.size() == 0 then
      env.err.print("Empty matrix input")
      env.exitcode(1)
      return
    end

    try
      let n = tokens(0)?.usize()?
      let count = n * n
      let a = Array[F64].init(0.0, count)
      let b = Array[F64].init(0.0, count)

      var idx: USize = 0
      while idx < count do
        a(idx)? = tokens(1 + idx)?.f64()?
        b(idx)? = tokens(1 + count + idx)?.f64()?
        idx = idx + 1
      end

      match MatrixMul.multiply(n, a, b)
      | let summary: MatrixSummary =>
        env.out.print("size " + summary.size.string())
        env.out.print("trace " + _fmt_fixed(summary.trace, 6))
        env.out.print("sum " + _fmt_fixed(summary.total_sum, 6))
        env.out.print(
          "corners " + _fmt_fixed(summary.c00, 6) + " " + _fmt_fixed(summary.cmid, 6) + " " + _fmt_fixed(summary.clast, 6)
        )
      else
        env.err.print("Malformed matrix input")
        env.exitcode(1)
      end
    else
      env.err.print("Malformed matrix input")
      env.exitcode(1)
    end

  fun _tokenize_whitespace(data: Array[U8] val): Array[String] =>
    let tokens = Array[String]
    let buf = String(32)
    for b in data.values() do
      if (b == ' ') or (b == '\t') or (b == '\n') or (b == '\r') then
        if buf.size() > 0 then
          tokens.push(buf.clone())
          buf.clear()
        end
      else
        buf.push(b)
      end
    end
    if buf.size() > 0 then
      tokens.push(buf.clone())
    end
    tokens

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
