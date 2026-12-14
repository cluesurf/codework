app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.Cmd
import pf.File
import pf.Stdout
import pf.Stderr
import pf.Sleep
import pf.OsStr exposing [OsStr]

JobInput : {
    id : Str,
    timeout_ms : U64,
}

Outcome : [
    JobOk(I64),
    JobHttpError(U64),
    JobTimeout,
]

JobResult : {
    id : Str,
    outcome : Outcome,
}

ActiveWorker : {
    id : Str,
    child : Cmd.Child,
    buf : List(U8),
}

strip_trailing_slash : Str -> Str
strip_trailing_slash = |url| {
    bytes = Str.to_utf8(url)
    var $end = List.len(bytes)
    while $end > 0 && Result.with_default(List.get(bytes, $end - 1), 0) == 47 {
        $end = $end - 1
    }
    Result.with_default(Str.from_utf8(List.take_first(bytes, $end)), url)
}

percent_encode : Str -> Str
percent_encode = |s| {
    hex = Str.to_utf8("0123456789ABCDEF")
    bytes = Str.to_utf8(s)
    var $out : List(U8) = []
    for c in bytes {
        safe = (c >= 65 && c <= 90) || (c >= 97 && c <= 122) ||
            (c >= 48 && c <= 57) || c == 45 || c == 95 || c == 46 || c == 126
        if safe {
            $out = List.append($out, c)
        } else {
            hi = Num.to_u64(Num.shift_right_zf_by(c, 4))
            lo = Num.to_u64(Num.bitwise_and(c, 0x0F))
            $out = List.append($out, 37)
            $out = List.append($out, Result.with_default(List.get(hex, hi), 48))
            $out = List.append($out, Result.with_default(List.get(hex, lo), 48))
        }
    }
    Result.with_default(Str.from_utf8($out), s)
}

format_timeout_sec : U64 -> Str
format_timeout_sec = |ms| {
    secs = ms // 1000
    rem = ms % 1000
    var $rem_str = Num.to_str(rem)
    while List.len(Str.to_utf8($rem_str)) < 3 {
        $rem_str = "0${$rem_str}"
    }
    "${Num.to_str(secs)}.${$rem_str}"
}

parse_jobs : Str -> List(JobInput)
parse_jobs = |text| {
    var $jobs : List(JobInput) = []
    for raw in Str.split_on(text, "\n") {
        line = Str.trim(raw)
        if Str.is_empty(line) || Str.starts_with(line, "#") {
            continue
        }
        parts = Str.split_on(Str.replace_each(line, "\t", " "), " ")
            |> List.keep_if(|p| !Str.is_empty(p))
        match parts {
            [id, timeout_str, ..] =>
                match Str.to_u64(timeout_str) {
                    Ok(tms) => {
                        $jobs = List.append($jobs, { id, timeout_ms: tms })
                    }
                    Err(_) => {}
                }
            _ => {}
        }
    }
    $jobs
}

compare_ascii : List(U8), List(U8) -> [LT, EQ, GT]
compare_ascii = |a, b| {
    len_a = List.len(a)
    len_b = List.len(b)
    min_len = if len_a < len_b { len_a } else { len_b }
    var $i : U64 = 0
    while $i < min_len {
        ba = Result.with_default(List.get(a, $i), 0)
        bb = Result.with_default(List.get(b, $i), 0)
        if ba < bb { return LT }
        if ba > bb { return GT }
        $i = $i + 1
    }
    if len_a < len_b { LT } else if len_a > len_b { GT } else { EQ }
}

parse_curl_output : Str, List(U8) -> JobResult
parse_curl_output = |id, raw_bytes| {
    text = Result.with_default(Str.from_utf8(raw_bytes), "")
    lines = Str.split_on(text, "\n")
    count = List.len(lines)
    if count == 0 {
        return { id, outcome: JobTimeout }
    }
    code_str = Str.trim(Result.with_default(List.get(lines, count - 1), ""))
    body_str = Str.trim(Str.join_with(List.take_first(lines, count - 1), "\n"))
    match Str.to_u64(code_str) {
        Ok(200) =>
            match Str.to_i64(body_str) {
                Ok(v) => { id, outcome: JobOk(v) }
                Err(_) => { id, outcome: JobTimeout }
            }
        Ok(code) =>
            if code > 0 {
                { id, outcome: JobHttpError(code) }
            } else {
                { id, outcome: JobTimeout }
            }
        Err(_) => { id, outcome: JobTimeout }
    }
}

spawn_job! : Str, JobInput => Try(ActiveWorker, _)
spawn_job! = |base_url, job| {
    url = "${base_url}/job/${percent_encode(job.id)}"
    timeout_str = format_timeout_sec(job.timeout_ms)
    child = Cmd.new("curl")
        .args(["-sS", "--max-time", timeout_str, "-w", "\n%{http_code}", url])
        .spawn!()?
    Ok({ id: job.id, child, buf: [] })
}

main! : List(OsStr) => Try({}, _)
main! = |args| {
    (raw_base_url, jobs_path, concurrency) = match args {
        [a0, a1, a2, ..] => {
            conc = match Str.to_u64(OsStr.display(a2)) {
                Ok(c) => if c > 1 { c } else { 1 }
                Err(_) => 4
            }
            (OsStr.display(a0), OsStr.display(a1), conc)
        }
        _ => {
            Stderr.line!("Usage: main <base_url> <jobs_file> <concurrency>")?
            return Err(Exit(1, "invalid arguments"))
        }
    }

    base_url = strip_trailing_slash(raw_base_url)
    jobs_bytes = File.read_bytes!(jobs_path)?
    jobs_text = Str.from_utf8(jobs_bytes)?
    jobs = parse_jobs(jobs_text)

    var $next_idx : U64 = 0
    total_jobs = List.len(jobs)
    var $active : List(ActiveWorker) = []
    var $results : List(JobResult) = []

    while $next_idx < total_jobs || !List.is_empty($active) {
        while List.len($active) < concurrency && $next_idx < total_jobs {
            job = Result.with_default(List.get(jobs, $next_idx), { id: "", timeout_ms: 1000 })
            $next_idx = $next_idx + 1
            match spawn_job!(base_url, job) {
                Ok(worker) => {
                    $active = List.append($active, worker)
                }
                Err(_) => {
                    $results = List.append($results, { id: job.id, outcome: JobTimeout })
                }
            }
        }

        if List.is_empty($active) {
            break
        }

        var $still_active : List(ActiveWorker) = []
        for worker in $active {
            chunk = match worker.child.read!(1) {
                Ok(bytes) => bytes
                Err(_) => []
            }
            next_buf = List.concat(worker.buf, chunk)
            match worker.child.poll!() {
                Ok(StillRunning) => {
                    $still_active = List.append($still_active, { id: worker.id, child: worker.child, buf: next_buf })
                }
                Ok(Exited(code)) => {
                    tail = match worker.child.read!(10) {
                        Ok(bytes) => bytes
                        Err(_) => []
                    }
                    full_buf = List.concat(next_buf, tail)
                    if code == 0 {
                        $results = List.append($results, parse_curl_output(worker.id, full_buf))
                    } else {
                        $results = List.append($results, { id: worker.id, outcome: JobTimeout })
                    }
                }
                Err(_) => {
                    $results = List.append($results, { id: worker.id, outcome: JobTimeout })
                }
            }
        }
        $active = $still_active
        if !List.is_empty($active) {
            Sleep.millis!(2)
        }
    }

    sorted = List.sort_with($results, |a, b| compare_ascii(Str.to_utf8(a.id), Str.to_utf8(b.id)))
    var $ok_count : U64 = 0
    var $fail_count : U64 = 0
    var $checksum : I64 = 0
    var $lines : List(Str) = []

    for res in sorted {
        match res.outcome {
            JobOk(v) => {
                $ok_count = $ok_count + 1
                $checksum = $checksum + v
                $lines = List.append($lines, "${res.id} ok ${Num.to_str(v)}")
            }
            JobHttpError(code) => {
                $fail_count = $fail_count + 1
                $lines = List.append($lines, "${res.id} http_error ${Num.to_str(code)}")
            }
            JobTimeout => {
                $fail_count = $fail_count + 1
                $lines = List.append($lines, "${res.id} timeout")
            }
        }
    }

    $lines = List.append($lines, "completed ${Num.to_str($ok_count)} failed ${Num.to_str($fail_count)} checksum ${Num.to_str($checksum)}")
    Stdout.line!(Str.join_with($lines, "\n"))
}
