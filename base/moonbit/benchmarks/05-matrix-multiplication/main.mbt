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
  let n = @strconv.parse_int(tokens[0]) catch {
    _ => abort("Invalid matrix size")
  }
  let count = n * n

  let a = FixedArray::make(count, 0.0)
  let b = FixedArray::make(count, 0.0)
  let c = FixedArray::make(count, 0.0)

  for i = 0; i < count; i = i + 1 {
    a[i] = @strconv.parse_double(tokens[1 + i]) catch { _ => 0.0 }
    b[i] = @strconv.parse_double(tokens[1 + count + i]) catch { _ => 0.0 }
  }

  for i = 0; i < n; i = i + 1 {
    let i_row = i * n
    for k = 0; k < n; k = k + 1 {
      let aik = a[i_row + k]
      let k_row = k * n
      for j = 0; j < n; j = j + 1 {
        c[i_row + j] = c[i_row + j] + aik * b[k_row + j]
      }
    }
  }

  let mut trace = 0.0
  for i = 0; i < n; i = i + 1 {
    trace = trace + c[i * n + i]
  }

  let mut sum = 0.0
  for i = 0; i < count; i = i + 1 {
    sum = sum + c[i]
  }

  let mid = n / 2
  println("size \{n}")
  println("trace \{format_fixed(trace, 6)}")
  println("sum \{format_fixed(sum, 6)}")
  println(
    "corners \{format_fixed(c[0], 6)} \{format_fixed(c[mid * n + mid], 6)} \{format_fixed(c[count - 1], 6)}",
  )
}
