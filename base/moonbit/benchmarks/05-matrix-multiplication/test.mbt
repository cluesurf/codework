fn format_fixed(value : Double, decimals : Int) -> String {
  let mut neg = value < 0.0
  let mag = if neg { -value } else { value }
  let mut scale : Int64 = 1L
  for i = 0; i < decimals; i = i + 1 {
    scale = scale * 10L
  }
  let int_f = mag.floor()
  let mut int_part = int_f.to_int64()
  let mut frac_part = ((mag - int_f) * scale.to_double() + 0.5).floor().to_int64()
  if frac_part >= scale {
    frac_part = frac_part - scale
    int_part = int_part + 1L
  }
  if int_part == 0L && frac_part == 0L {
    neg = false
  }
  let frac_raw = frac_part.to_string()
  let sb = StringBuilder::new()
  if neg {
    sb.write_char('-')
  }
  sb.write_string(int_part.to_string())
  sb.write_char('.')
  for i = frac_raw.length(); i < decimals; i = i + 1 {
    sb.write_char('0')
  }
  sb.write_string(frac_raw)
  sb.to_string()
}

fn split_whitespace(text : String) -> Array[String] {
  let tokens : Array[String] = []
  let cur = StringBuilder::new()
  let mut has = false
  for i = 0; i < text.length(); i = i + 1 {
    let ch = text.code_unit_at(i).to_int()
    if ch == 32 || ch == 9 || ch == 10 || ch == 13 || ch == 11 || ch == 12 {
      if has {
        tokens.push(cur.to_string())
        cur.reset()
        has = false
      }
    } else {
      cur.write_char(ch.unsafe_to_char())
      has = true
    }
  }
  if has {
    tokens.push(cur.to_string())
  }
  tokens
}

fn parse_int_opt(s : String) -> Int? {
  let len = s.length()
  if len == 0 {
    return None
  }
  let mut i = 0
  let mut neg = false
  let first = s.code_unit_at(0).to_int()
  if first == 45 {
    neg = true
    i = 1
  } else if first == 43 {
    i = 1
  }
  if i >= len {
    return None
  }
  let mut val = 0
  while i < len {
    let c = s.code_unit_at(i).to_int()
    if c < 48 || c > 57 {
      return None
    }
    val = val * 10 + (c - 48)
    i = i + 1
  }
  Some(if neg { -val } else { val })
}

fn parse_double_or(s : String, fallback : Double) -> Double {
  let len = s.length()
  if len == 0 {
    return fallback
  }
  let mut i = 0
  let mut neg = false
  let first = s.code_unit_at(0).to_int()
  if first == 45 {
    neg = true
    i = 1
  } else if first == 43 {
    i = 1
  }
  if i >= len {
    return fallback
  }
  let mut int_part = 0.0
  let mut digits = 0
  while i < len {
    let c = s.code_unit_at(i).to_int()
    if c >= 48 && c <= 57 {
      int_part = int_part * 10.0 + (c - 48).to_double()
      digits = digits + 1
      i = i + 1
    } else {
      break
    }
  }
  let mut frac_part = 0.0
  let mut frac_scale = 1.0
  if i < len && s.code_unit_at(i).to_int() == 46 {
    i = i + 1
    while i < len {
      let c = s.code_unit_at(i).to_int()
      if c >= 48 && c <= 57 {
        frac_part = frac_part * 10.0 + (c - 48).to_double()
        frac_scale = frac_scale * 10.0
        digits = digits + 1
        i = i + 1
      } else {
        break
      }
    }
  }
  if digits == 0 {
    return fallback
  }
  let mut val = int_part + frac_part / frac_scale
  if i < len {
    let ec = s.code_unit_at(i).to_int()
    if ec == 101 || ec == 69 {
      i = i + 1
      let mut exp_neg = false
      if i < len {
        let sc = s.code_unit_at(i).to_int()
        if sc == 45 {
          exp_neg = true
          i = i + 1
        } else if sc == 43 {
          i = i + 1
        }
      }
      let mut exp_digits = 0
      let mut exp_val = 0
      while i < len {
        let c = s.code_unit_at(i).to_int()
        if c >= 48 && c <= 57 {
          exp_val = exp_val * 10 + (c - 48)
          exp_digits = exp_digits + 1
          i = i + 1
        } else {
          break
        }
      }
      if exp_digits == 0 {
        return fallback
      }
      let mut pow10 = 1.0
      let mut k = 0
      while k < exp_val {
        pow10 = pow10 * 10.0
        k = k + 1
      }
      if exp_neg {
        val = val / pow10
      } else {
        val = val * pow10
      }
    }
  }
  if i != len {
    return fallback
  }
  if neg { -val } else { val }
}

fn main {
  let args = @env.args()
  if args.length() < 2 {
    abort("Usage: program <input_file>")
  }

  let file_path = args[1]
  let content = @fs.read_file_to_string(path=file_path) catch {
    err => abort("Failed to read \{file_path}: \{err}")
  }

  let tokens = split_whitespace(content)
  let n = match parse_int_opt(tokens[0]) {
    Some(v) => v
    None => abort("Invalid matrix size")
  }
  let count = n * n

  let a = FixedArray::make(count, 0.0)
  let b = FixedArray::make(count, 0.0)

  for i = 0; i < count; i = i + 1 {
    a[i] = parse_double_or(tokens[1 + i], 0.0)
    b[i] = parse_double_or(tokens[1 + count + i], 0.0)
  }

  let summary = matmul_and_summarize(n, a, b)
  println("size \{n}")
  println("trace \{format_fixed(summary.trace, 6)}")
  println("sum \{format_fixed(summary.sum, 6)}")
  println(
    "corners \{format_fixed(summary.c00, 6)} \{format_fixed(summary.cmid, 6)} \{format_fixed(summary.clast, 6)}",
  )
}
