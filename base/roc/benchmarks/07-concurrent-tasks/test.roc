app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.Cmd
import pf.File
import pf.Stdout
import pf.Stderr
import pf.Sleep
import pf.OsStr exposing [OsStr]
import Code

ActiveWorker : {
    id : Str,
    child : Cmd.Child,
    buf : List(U8),
}

spawn_job! : Str, Code.JobInput => Try(ActiveWorker, _)
spawn_job! = |base_url, job| {
    url = "${base_url}/job/${Code.percent_encode(job.id)}"
    timeout_str = Code.format_timeout_sec(job.timeout_ms)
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

    base_url = Code.strip_trailing_slash(raw_base_url)
    jobs_bytes = File.read_bytes!(jobs_path)?
    jobs_text = Str.from_utf8(jobs_bytes)?
    jobs = Code.parse_jobs(jobs_text)

    var $next_idx : U64 = 0
    total_jobs = List.len(jobs)
    var $active : List(ActiveWorker) = []
    var $results : List(Code.JobResult) = []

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
                Ok(Exited(code_num)) => {
                    tail = match worker.child.read!(10) {
                        Ok(bytes) => bytes
                        Err(_) => []
                    }
                    full_buf = List.concat(next_buf, tail)
                    if code_num == 0 {
                        $results = List.append($results, Code.parse_curl_output(worker.id, full_buf))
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

    sorted = Code.sort_results($results)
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
            JobHttpError(err_code) => {
                $fail_count = $fail_count + 1
                $lines = List.append($lines, "${res.id} http_error ${Num.to_str(err_code)}")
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
