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

async fn main {
  let args = @env.args()
  if args.length() < 4 {
    abort("Usage: program <base_url> <jobs_file> <concurrency>")
  }

  let base_url = strip_trailing_slash(args[1])
  let jobs_path = args[2]
  let raw_conc = match parse_int_opt(args[3]) {
    Some(v) => v
    None => 4
  }
  let concurrency = if raw_conc < 1 { 1 } else { raw_conc }

  let content = @fs.read_file_to_string(path=jobs_path) catch {
    err => abort("Failed to read \{jobs_path}: \{err}")
  }

  let jobs : Array[JobSpec] = []
  let lines = split_lines(content)
  for i = 0; i < lines.length(); i = i + 1 {
    let line = trim_ascii(lines[i])
    if line.length() == 0 || line.code_unit_at(0).to_int() == 35 {
      continue
    }
    let parts = split_fields(line)
    if parts.length() >= 2 {
      let timeout_ms = match parse_int_opt(parts[1]) {
        Some(v) => v
        None => continue
      }
      jobs.push({ id: parts[0], timeout_ms })
    }
  }

  let results = run_jobs(base_url, jobs, concurrency)

  let mut completed = 0
  let mut failed = 0
  let mut checksum : Int64 = 0L
  let out = StringBuilder::new()

  for i = 0; i < results.length(); i = i + 1 {
    let res = results[i]
    match res.outcome {
      Ok(val) => {
        completed = completed + 1
        checksum = checksum + val
        out.write_string("\{res.id} ok \{val}\n")
      }
      HttpError(code) => {
        failed = failed + 1
        out.write_string("\{res.id} http_error \{code}\n")
      }
      Timeout => {
        failed = failed + 1
        out.write_string("\{res.id} timeout\n")
      }
    }
  }

  out.write_string("completed \{completed} failed \{failed} checksum \{checksum}")
  println(out.to_string())
}
