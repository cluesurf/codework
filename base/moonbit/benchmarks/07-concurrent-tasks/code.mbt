pub struct JobSpec {
  id : String
  timeout_ms : Int
}

pub enum Outcome {
  Ok(Int64)
  HttpError(Int)
  Timeout
}

pub struct JobResult {
  id : String
  outcome : Outcome
}

fn is_space_code(c : Int) -> Bool {
  c == 32 || c == 9 || c == 10 || c == 13 || c == 11 || c == 12
}

pub fn trim_ascii(text : String) -> String {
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

pub fn strip_trailing_slash(url : String) -> String {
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

pub fn split_fields(line : String) -> Array[String] {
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

fn parse_int64_opt(s : String) -> Int64? {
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
  let mut val : Int64 = 0L
  while i < len {
    let c = s.code_unit_at(i).to_int()
    if c < 48 || c > 57 {
      return None
    }
    val = val * 10L + (c - 48).to_int64()
    i = i + 1
  }
  Some(if neg { -val } else { val })
}

async fn run_job(base_url : String, job : JobSpec) -> JobResult {
  if job.timeout_ms <= 0 {
    return { id: job.id, outcome: Timeout }
  }
  let url = "\{base_url}/job/\{percent_encode(job.id)}"
  try {
    let outcome = @async.with_timeout(job.timeout_ms, fn() {
      let (response, body) = @http.get(url)
      if response.code != 200 {
        HttpError(response.code)
      } else {
        let text = trim_ascii(body.text())
        match parse_int64_opt(text) {
          Some(val) => Ok(val)
          None => Timeout
        }
      }
    })
    { id: job.id, outcome }
  } catch {
    _ => { id: job.id, outcome: Timeout }
  }
}

pub async fn run_jobs(
  base_url : String,
  jobs : Array[JobSpec],
  concurrency : Int,
) -> Array[JobResult] {
  let results : Array[JobResult] = []
  if jobs.length() > 0 {
    let worker_count = if concurrency < jobs.length() {
      concurrency
    } else {
      jobs.length()
    }
    let sem = @semaphore.Semaphore::new(worker_count)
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
  results
}
