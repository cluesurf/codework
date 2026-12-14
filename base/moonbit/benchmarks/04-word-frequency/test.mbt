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

  let (entries, total, unique) = count_words(data)
  let limit = if top_n < entries.length() { top_n } else { entries.length() }
  let out = StringBuilder::new()
  for i = 0; i < limit; i = i + 1 {
    out.write_string("\{entries[i].0} \{entries[i].1}\n")
  }
  out.write_string("total \{total} unique \{unique}")
  println(out.to_string())
}
