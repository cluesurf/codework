fn parse_int_or(s : String, fallback : Int) -> Int {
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
  let mut val = 0
  while i < len {
    let c = s.code_unit_at(i).to_int()
    if c < 48 || c > 57 {
      return fallback
    }
    val = val * 10 + (c - 48)
    i = i + 1
  }
  if neg { -val } else { val }
}

fn main {
  let args = @env.args()
  if args.length() < 2 {
    abort("Usage: program <input_file> [top_n]")
  }

  let file_path = args[1]
  let top_n = if args.length() > 2 {
    let parsed = parse_int_or(args[2], 10)
    if parsed < 0 { 0 } else { parsed }
  } else {
    10
  }

  let data = @fs.read_file_to_bytes(path=file_path) catch {
    err => abort("Failed to read \{file_path}: \{err}")
  }

  let (entries, total, unique) = count_words(data)
  let limit = if top_n < entries.length() { top_n } else { entries.length() }
  let out = StringBuilder::new()
  for i = 0; i < limit; i = i + 1 {
    out.write_string("\{entries[i].0} \{entries[i].1}\n")
  }
  out.write_string("total \{total} unique \{unique}")
  println(out.to_string())
}
