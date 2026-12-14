priv struct JobSpec {
  id : String
  timeout_ms : Int
}

priv enum Outcome {
  Ok(Int64)
  HttpError(Int)
  Timeout
}

priv struct JobResult {
  id : String
  outcome : Outcome
}

fn is_space_code(c : Int) -> Bool {
  c == 32 || c == 9 || c == 10 || c == 13 || c == 11 || c == 12
}

fn trim_ascii(text : String) -> String {
  let len = text.length()
  let mut start = 0
  while start < len && is_space_code(text.code_unit_at(start).to_int()) {
    start = start + 1
  }
  let mut stop = len
  while stop > start && is_space_code(text.code_unit_at(stop - 1).to_int()) {
    stop = stop - 1
  }
  let sb = StringBuilder::new()
  for i = start; i < stop; i = i + 1 {
    sb.write_char(text.code_unit_at(i).to_int().unsafe_to_char())
  }
  sb.to_string()
}

fn strip_trailing_slash(url : String) -> String {
  let mut end = url.length()
  while end > 0 && url.code_unit_at(end - 1).to_int() == 47 {
    end = end - 1
  }
  let sb = StringBuilder::new()
  for i = 0; i < end; i = i + 1 {
    sb.write_char(url.code_unit_at(i).to_int().unsafe_to_char())
  }
  sb.to_string()
}

fn split_fields(line : String) -> Array[String] {
  let fields : Array[String] = []
  let cur = StringBuilder::new()
  let mut has = false
  for i = 0; i < line.length(); i = i + 1 {
    let ch = line.code_unit_at(i).to_int()
    if is_space_code(ch) {
      if has {
        fields.push(cur.to_string())
        cur.reset()
        has = false
      }
    } else {
      cur.write_char(ch.unsafe_to_char())
      has = true
    }
  }
  if has {
    fields.push(cur.to_string())
  }
  fields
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

fn hex_upper(n : Int) -> Char {
  if n < 10 {
    (48 + n).unsafe_to_char()
  } else {
    (55 + n).unsafe_to_char()
  }
}

fn percent_encode(input : String) -> String {
  let sb = StringBuilder::new()
  for i = 0; i < input.length(); i = i + 1 {
    let c = input.code_unit_at(i).to_int() & 0xff
    let safe = (c >= 65 && c <= 90) ||
      (c >= 97 && c <= 122) ||
      (c >= 48 && c <= 57) ||
      c == 45 ||
      c == 95 ||
      c == 46 ||
      c == 126
    if safe {
      sb.write_char(c.unsafe_to_char())
    } else {
      sb.write_char('%')
      sb.write_char(hex_upper(c >> 4))
      sb.write_char(hex_upper(c & 0x0f))
    }
  }
  sb.to_string()
}

async fn run_job(base_url : String, job : JobSpec) -> JobResult {
  let url = "\{base_url}/job/\{percent_encode(job.id)}"
  try {
    let outcome = @async.with_timeout(job.timeout_ms, fn() {
      let (response, body) = @http.get(url)
      if response.code != 200 {
        HttpError(response.code)
      } else {
        let text = trim_ascii(body.text())
        let val = @strconv.parse_int64(text) catch { _ => return Timeout }
        Ok(val)
      }
    })
    { id: job.id, outcome }
  } catch {
    _ => { id: job.id, outcome: Timeout }
  }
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

  let results : Array[JobResult] = []
  if jobs.length() > 0 {
    let worker_count = if concurrency < jobs.length() {
      concurrency
    } else {
      jobs.length()
    }
    let sem = @semaphore.Semaphore(worker_count)
    @async.with_task_group(fn(group) {
      for i = 0; i < jobs.length(); i = i + 1 {
        let job = jobs[i]
        group.spawn_bg(fn() {
          sem.acquire()
          defer sem.release()
          results.push(run_job(base_url, job))
        })
      }
    })
  }

  results.sort_by(fn(a, b) { a.id.compare(b.id) })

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
