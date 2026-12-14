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

async fn main {
  let args = @env.args()
  if args.length() < 4 {
    abort("Usage: program <base_url> <jobs_file> <concurrency>")
  }

  let base_url = strip_trailing_slash(args[1])
  let jobs_path = args[2]
  let raw_conc = @strconv.parse_int(args[3]) catch { _ => 4 }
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
      let timeout_ms = @strconv.parse_int(parts[1]) catch { _ => continue }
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
