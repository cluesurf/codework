use "collections"
use "files"
use "net"
use "time"

class val JobSpec
  let id: String
  let timeout_ms: U64

  new val create(id': String, timeout_ms': U64) =>
    id = id'
    timeout_ms = timeout_ms'

class val JobOutcome is Comparable[JobOutcome]
  let id: String
  let kind: U8
  let value: I64

  new val create(id': String, kind': U8, value': I64) =>
    id = id'
    kind = kind'
    value = value'

  fun box compare(that: box->JobOutcome): Compare =>
    id.compare(that.id)

class JobTimerNotify is TimerNotify
  let _runner: JobRunner

  new iso create(runner: JobRunner) =>
    _runner = runner

  fun ref apply(timer: Timer, count: U64): Bool =>
    _runner.on_timeout()
    false

class JobTCPNotify is TCPConnectionNotify
  let _runner: JobRunner
  let _request: String

  new iso create(runner: JobRunner, request: String) =>
    _runner = runner
    _request = request

  fun ref connected(conn: TCPConnection ref) =>
    conn.write(_request)

  fun ref connect_failed(conn: TCPConnection ref) =>
    _runner.on_connect_failed()

  fun ref received(conn: TCPConnection ref, data: Array[U8] iso, times: USize): Bool =>
    _runner.on_received(consume data)
    true

  fun ref closed(conn: TCPConnection ref) =>
    _runner.on_closed()

actor JobRunner
  let _coordinator: Coordinator
  let _tcp_auth: TCPConnectAuth
  let _timers: Timers
  let _host: String
  let _port: String
  let _host_header: String
  let _base_path: String
  let _job: JobSpec
  var _done: Bool = false
  var _conn: (TCPConnection | None) = None
  var _timer: (Timer tag | None) = None
  let _resp: Array[U8] = Array[U8]

  new create(
    coordinator: Coordinator,
    tcp_auth: TCPConnectAuth,
    timers: Timers,
    host: String,
    port: String,
    host_header: String,
    base_path: String,
    job: JobSpec
  ) =>
    _coordinator = coordinator
    _tcp_auth = tcp_auth
    _timers = timers
    _host = host
    _port = port
    _host_header = host_header
    _base_path = base_path
    _job = job

  be start() =>
    let ns = _job.timeout_ms.max(1) * 1_000_000
    let timer = Timer(JobTimerNotify(this), ns)
    let t_tag: Timer tag = timer
    _timer = t_tag
    _timers(consume timer)
    let req = _build_request()
    _conn = TCPConnection(_tcp_auth, JobTCPNotify(this, req), _host, _port)

  be on_received(chunk: Array[U8] val) =>
    if _done then
      return
    end
    for b in chunk.values() do
      _resp.push(b)
    end

  be on_closed() =>
    if _done then
      return
    end
    _done = true
    _cancel_timer()
    _conn = None
    _coordinator.finish_job(_parse_http_response())

  be on_connect_failed() =>
    if _done then
      return
    end
    _done = true
    _cancel_timer()
    _conn = None
    _coordinator.finish_job(JobOutcome(_job.id, 2, 0))

  be on_timeout() =>
    if _done then
      return
    end
    _done = true
    _timer = None
    _close_conn()
    _coordinator.finish_job(JobOutcome(_job.id, 2, 0))

  fun ref _cancel_timer() =>
    match _timer
    | let t: Timer tag =>
      _timers.cancel(t)
      _timer = None
    end

  fun ref _close_conn() =>
    match _conn
    | let c: TCPConnection =>
      c.dispose()
      _conn = None
    end

  fun _build_request(): String =>
    "GET " + _base_path + "/job/" + _percent_encode(_job.id) +
      " HTTP/1.1\r\nHost: " + _host_header + "\r\nConnection: close\r\n\r\n"

  fun _percent_encode(s: String): String =>
    let hex = "0123456789ABCDEF"
    let out = recover iso String(s.size()) end
    for b in s.values() do
      let safe =
        ((b >= 'A') and (b <= 'Z')) or
        ((b >= 'a') and (b <= 'z')) or
        ((b >= '0') and (b <= '9')) or
        (b == '-') or (b == '_') or (b == '.') or (b == '~')
      if safe then
        out.push(b)
      else
        out.push('%')
        try
          out.push(hex((b >> 4).usize())?)
          out.push(hex((b and 0x0F).usize())?)
        end
      end
    end
    consume out

  fun _parse_http_response(): JobOutcome =>
    let raw = recover iso String(_resp.size()) end
    for b in _resp.values() do
      raw.push(b)
    end
    let text: String = consume raw

    var sep_idx: ISize = -1
    var sep_len: USize = 4
    try
      sep_idx = text.find("\r\n\r\n")?
    else
      try
        sep_idx = text.find("\n\n")?
        sep_len = 2
      else
        return JobOutcome(_job.id, 2, 0)
      end
    end

    let hdr_end = sep_idx.usize()
    let headers: String = text.substring(0, hdr_end.isize())
    let raw_body: String = text.substring((hdr_end + sep_len).isize())

    let line_end: ISize =
      try
        headers.find("\n")?
      else
        headers.size().isize()
      end
    let status_line: String = headers.substring(0, line_end)

    let sp1: USize =
      try
        status_line.find(" ")?.usize()
      else
        return JobOutcome(_job.id, 2, 0)
      end

    var code_start = sp1 + 1
    try
      while (code_start < status_line.size()) and (status_line(code_start)? == ' ') do
        code_start = code_start + 1
      end
    end
    var code_end = code_start
    try
      while (code_end < status_line.size()) and (status_line(code_end)? >= '0') and (status_line(code_end)? <= '9') do
        code_end = code_end + 1
      end
    end

    let status_code: I64 =
      try
        status_line.substring(code_start.isize(), code_end.isize()).i64()?
      else
        return JobOutcome(_job.id, 2, 0)
      end

    if status_code != 200 then
      return JobOutcome(_job.id, 1, status_code)
    end

    let lower_hdr: String = headers.lower()
    let is_chunked =
      try
        lower_hdr.find("transfer-encoding:")?
        lower_hdr.find("chunked")?
        true
      else
        false
      end
    let body: String =
      if is_chunked then
        match _decode_chunked(raw_body)
        | let decoded: String => decoded
        else
          return JobOutcome(_job.id, 2, 0)
        end
      else
        raw_body
      end

    let trimmed_mut = body.clone()
    trimmed_mut.strip()
    let trimmed: String = consume trimmed_mut
    try
      let val = trimmed.i64()?
      JobOutcome(_job.id, 0, val)
    else
      JobOutcome(_job.id, 2, 0)
    end

  fun _decode_chunked(raw: String): (String | None) =>
    let out = recover iso String(raw.size()) end
    var pos: USize = 0
    let len = raw.size()
    while pos < len do
      let crlf: USize =
        try
          raw.find("\r\n", pos.isize())?.usize()
        else
          return None
        end
      var size_part: String = raw.substring(pos.isize(), crlf.isize())
      try
        let semi = size_part.find(";")?
        size_part = size_part.substring(0, semi)
      end
      let size_mut = size_part.clone()
      size_mut.strip()
      let chunk_size: USize =
        try
          ("0x" + consume size_mut).usize()?
        else
          return None
        end
      pos = crlf + 2
      if chunk_size == 0 then
        return consume out
      end
      if (pos + chunk_size) > len then
        return None
      end
      out.append(raw.substring(pos.isize(), (pos + chunk_size).isize()))
      pos = pos + chunk_size
      try
        if ((pos + 2) <= len) and (raw(pos)? == '\r') and (raw(pos + 1)? == '\n') then
          pos = pos + 2
        end
      end
    end
    consume out

actor Coordinator
  let _env: Env
  let _tcp_auth: TCPConnectAuth
  let _timers: Timers
  let _host: String
  let _port: String
  let _host_header: String
  let _base_path: String
  let _jobs: Array[JobSpec] val
  let _concurrency: USize
  var _next_idx: USize = 0
  var _active: USize = 0
  let _results: Array[JobOutcome]

  new create(
    env: Env,
    tcp_auth: TCPConnectAuth,
    timers: Timers,
    host: String,
    port: String,
    host_header: String,
    base_path: String,
    jobs: Array[JobSpec] val,
    concurrency: USize
  ) =>
    _env = env
    _tcp_auth = tcp_auth
    _timers = timers
    _host = host
    _port = port
    _host_header = host_header
    _base_path = base_path
    _jobs = jobs
    _concurrency = concurrency.max(1)
    _results = Array[JobOutcome](jobs.size())

  be start() =>
    if _jobs.size() == 0 then
      _env.out.print("completed 0 failed 0 checksum 0")
      _timers.dispose()
      return
    end
    _dispatch()

  fun ref _dispatch() =>
    while (_active < _concurrency) and (_next_idx < _jobs.size()) do
      try
        let job = _jobs(_next_idx)?
        _next_idx = _next_idx + 1
        _active = _active + 1
        let runner = JobRunner(
          this,
          _tcp_auth,
          _timers,
          _host,
          _port,
          _host_header,
          _base_path,
          job
        )
        runner.start()
      end
    end

  be finish_job(outcome: JobOutcome) =>
    _results.push(outcome)
    if _active > 0 then
      _active = _active - 1
    end
    _dispatch()

    if _results.size() == _jobs.size() then
      Sort[Array[JobOutcome], JobOutcome](_results)
      var ok_count: USize = 0
      var fail_count: USize = 0
      var checksum: I64 = 0

      for item in _results.values() do
        if item.kind == 0 then
          ok_count = ok_count + 1
          checksum = checksum + item.value
          _env.out.print(item.id + " ok " + item.value.string())
        elseif item.kind == 1 then
          fail_count = fail_count + 1
          _env.out.print(item.id + " http_error " + item.value.string())
        else
          fail_count = fail_count + 1
          _env.out.print(item.id + " timeout")
        end
      end

      _env.out.print(
        "completed " + ok_count.string() +
        " failed " + fail_count.string() +
        " checksum " + checksum.string()
      )
      _timers.dispose()
    end

actor Main
  new create(env: Env) =>
    let raw_url: String =
      try
        env.args(1)?
      else
        env.err.print("Usage: main <base_url> <jobs_file> <concurrency>")
        env.exitcode(1)
        return
      end

    let jobs_path: String =
      try
        env.args(2)?
      else
        env.err.print("Usage: main <base_url> <jobs_file> <concurrency>")
        env.exitcode(1)
        return
      end

    var concurrency: USize = 4
    try
      concurrency = env.args(3)?.usize()?.max(1)
    end

    (let host, let port, let host_header, let base_path) = _parse_url(raw_url)

    let text: String =
      match OpenFile(FilePath(FileAuth(env.root), jobs_path))
      | let file: File =>
        let buf = file.read(file.size())
        file.dispose()
        String.from_array(consume buf)
      else
        env.err.print("Failed to open jobs file: " + jobs_path)
        env.exitcode(1)
        return
      end

    let jobs_iso = recover iso Array[JobSpec] end
    for raw_line in text.split_by("\n").values() do
      let line_mut = raw_line.clone()
      line_mut.strip()
      let line: String = consume line_mut
      if (line.size() == 0) or (try line(0)? == '#' else false end) then
        continue
      end
      let parts = Array[String]
      let tok = String(32)
      for b in line.values() do
        if (b == ' ') or (b == '\t') then
          if tok.size() > 0 then
            parts.push(tok.clone())
            tok.clear()
          end
        else
          tok.push(b)
        end
      end
      if tok.size() > 0 then
        parts.push(tok.clone())
      end
      if parts.size() >= 2 then
        try
          let id = parts(0)?
          let timeout_ms = parts(1)?.u64()?
          jobs_iso.push(JobSpec(id, timeout_ms))
        end
      end
    end

    let jobs: Array[JobSpec] val = consume jobs_iso
    let timers = Timers
    let coord = Coordinator(
      env,
      TCPConnectAuth(env.root),
      timers,
      host,
      port,
      host_header,
      base_path,
      jobs,
      concurrency
    )
    coord.start()

  fun _parse_url(raw_url: String): (String, String, String, String) =>
    var rest =
      if raw_url.at("http://") then
        raw_url.substring(7)
      else
        raw_url
      end

    var authority = rest
    var base_path = ""
    try
      let slash = rest.find("/")?
      authority = rest.substring(0, slash)
      let bp_mut = rest.substring(slash).clone()
      bp_mut.rstrip("/")
      base_path = consume bp_mut
    end

    var host = authority
    var port = "80"
    try
      let colon = authority.rfind(":")?
      host = authority.substring(0, colon)
      port = authority.substring(colon + 1)
    end

    (host, port, authority, base_path)
