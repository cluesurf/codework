fn main {
  let args = @env.args()
  if args.length() < 2 {
    abort("Usage: program <input_file> [top_n]")
  }

  let file_path = args[1]
  let top_n = if args.length() > 2 {
    let parsed = @strconv.parse_int(args[2]) catch { _ => 10 }
    if parsed < 0 { 0 } else { parsed }
  } else {
    10
  }

  let data = @fs.read_file_to_bytes(path=file_path) catch {
    err => abort("Failed to read \{file_path}: \{err}")
  }

  let counts : Map[String, Int] = {}
  let current = StringBuilder::new()
  let mut has_chars = false
  let mut total = 0

  for i = 0; i < data.length(); i = i + 1 {
    let b = data[i].to_int()
    if (b >= 65 && b <= 90) || (b >= 97 && b <= 122) {
      let lower = if b <= 90 { b + 32 } else { b }
      current.write_char(lower.unsafe_to_char())
      has_chars = true
    } else if has_chars {
      let word = current.to_string()
      current.reset()
      has_chars = false
      let prev = counts.get(word).unwrap_or(0)
      counts[word] = prev + 1
      total = total + 1
    }
  }

  if has_chars {
    let word = current.to_string()
    let prev = counts.get(word).unwrap_or(0)
    counts[word] = prev + 1
    total = total + 1
  }

  let entries : Array[(String, Int)] = []
  counts.each(fn(word, count) { entries.push((word, count)) })
  entries.sort_by(fn(a, b) {
    if a.1 != b.1 {
      b.1.compare(a.1)
    } else {
      a.0.compare(b.0)
    }
  })

  let limit = if top_n < entries.length() { top_n } else { entries.length() }
  let out = StringBuilder::new()
  for i = 0; i < limit; i = i + 1 {
    out.write_string("\{entries[i].0} \{entries[i].1}\n")
  }
  out.write_string("total \{total} unique \{counts.length()}")
  println(out.to_string())
}
