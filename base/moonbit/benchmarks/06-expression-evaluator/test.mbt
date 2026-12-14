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

fn split_lines(text : String) -> Array[String] {
  let out : Array[String] = []
  let cur = StringBuilder::new()
  for i = 0; i < text.length(); i = i + 1 {
    let ch = text.code_unit_at(i).to_int()
    if ch == 10 {
      out.push(cur.to_string())
      cur.reset()
    } else if ch != 13 {
      cur.write_char(ch.unsafe_to_char())
    }
  }
  out.push(cur.to_string())
  out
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

  let lines = split_lines(content)
  let out = StringBuilder::new()
  let env : Array[(String, Double)] = []

  for i = 0; i < lines.length(); i = i + 1 {
    let line = trim_ascii(lines[i])
    if line.length() == 0 || line.code_unit_at(0).to_int() == 35 {
      continue
    }
    match eval_line(line, env) {
      Ok(normalized) => out.write_string("ok \{format_fixed(normalized, 6)}\n")
      Err(tag) => out.write_string("error \{tag}\n")
    }
  }

  let text = out.to_string()
  if text.length() > 0 {
    print(text)
  }
}
