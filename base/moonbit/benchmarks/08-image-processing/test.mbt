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

fn main {
  let args = @env.args()
  if args.length() < 5 {
    abort("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
  }

  let input_path = args[1]
  let output_path = args[2]
  let out_w = match parse_int_opt(args[3]) {
    Some(v) => v
    None => abort("Invalid out_width")
  }
  let out_h = match parse_int_opt(args[4]) {
    Some(v) => v
    None => abort("Invalid out_height")
  }
  let _workers = if args.length() > 5 {
    let w = match parse_int_opt(args[5]) {
      Some(v) => v
      None => 1
    }
    if w < 1 { 1 } else { w }
  } else {
    1
  }

  let raw = @fs.read_file_to_bytes(path=input_path) catch {
    err => abort("Failed to read \{input_path}: \{err}")
  }

  let result = process_image(raw, out_w, out_h)

  @fs.write_bytes_to_file(path=output_path, content=result.pgm_bytes) catch {
    err => abort("Failed to write \{output_path}: \{err}")
  }

  println(
    "dimensions \{out_w}x\{out_h} min \{result.min_byte} max \{result.max_byte} mean \{format_fixed(result.mean, 4)} sum \{result.sum}",
  )
}
