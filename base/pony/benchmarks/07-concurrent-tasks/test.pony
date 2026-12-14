use "files"
use "net"
use "time"

actor Main
  new create(env: Env) =>
    let raw_url: String =
      try
        env.args(1)?
      else
        env.err.print("Usage: test <base_url> <jobs_file> <concurrency>")
        env.exitcode(1)
        return
      end

    let jobs_path: String =
      try
        env.args(2)?
      else
        env.err.print("Usage: test <base_url> <jobs_file> <concurrency>")
        env.exitcode(1)
        return
      end

    var concurrency: USize = 4
    try
      concurrency = env.args(3)?.usize()?.max(1)
    end

    (let host, let port, let host_header, let base_path) = UrlParser.parse(raw_url)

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
      env.out,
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
