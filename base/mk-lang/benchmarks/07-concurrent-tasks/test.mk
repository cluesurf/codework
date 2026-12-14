import "./code"

export Main(sys: &System): Error!void {
    if sys.args.Len() < 4 {
        try sys.Print("Usage: test.mk <base_url> <jobs_file> <concurrency>\n", ())
        return
    }

    let baseUrl = sys.args[1].TrimEnd("/")
    let text = try sys.fs.ReadText(sys.alloc, sys.args[2])
    var concurrency = sys.ParseInt(sys.args[3]) catch 1
    if concurrency < 1 { concurrency = 1 }

    var jobs = List<JobSpec>.New(sys.alloc)
    for raw in text.Lines() {
        let line = raw.Trim()
        if line.Len() == 0 || line.StartsWith("#") { continue }
        let parts = try line.SplitWhitespace(sys.alloc)
        if parts.Len() >= 2 {
            let ms = sys.ParseInt(parts[1]) catch { continue }
            try jobs.Push(JobSpec{ jobId: parts[0], timeoutMs: ms })
        }
    }

    let results = try RunAllJobs(sys, &baseUrl, &jobs, concurrency)
    var completed: i64 = 0
    var failed: i64 = 0
    var checksum: i64 = 0

    for res in results.Slice() {
        if res.status == "ok" {
            completed += 1
            checksum += res.detail
            try sys.Print("{id} ok {val}\n", (id: res.jobId, val: res.detail))
        } else if res.status == "http_error" {
            failed += 1
            try sys.Print("{id} http_error {code}\n", (id: res.jobId, code: res.detail))
        } else {
            failed += 1
            try sys.Print("{id} timeout\n", (id: res.jobId))
        }
    }

    try sys.Print("completed {c} failed {f} checksum {s}\n", (c: completed, f: failed, s: checksum))
}
