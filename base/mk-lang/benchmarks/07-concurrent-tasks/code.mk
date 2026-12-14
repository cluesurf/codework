export struct JobSpec {
    jobId: String
    timeoutMs: i64
}

export struct JobResult {
    jobId: String
    status: String
    detail: i64
}

export RunJob(sys: &System, baseUrl: &String, spec: &JobSpec): JobResult {
    if spec.timeoutMs <= 0 {
        return JobResult{ jobId: spec.jobId, status: String.From("timeout"), detail: 0 }
    }
    let encoded = sys.net.UrlEncode(sys.alloc, &spec.jobId) catch {
        return JobResult{ jobId: spec.jobId, status: String.From("timeout"), detail: 0 }
    }
    let url = String.Format(sys.alloc, "{base}/job/{id}", (base: baseUrl, id: encoded)) catch {
        return JobResult{ jobId: spec.jobId, status: String.From("timeout"), detail: 0 }
    }
    let resp = sys.net.HttpGetTimeout(sys.alloc, &url, spec.timeoutMs) catch {
        return JobResult{ jobId: spec.jobId, status: String.From("timeout"), detail: 0 }
    }
    if resp.status != 200 {
        return JobResult{ jobId: spec.jobId, status: String.From("http_error"), detail: resp.status }
    }
    let val = sys.ParseInt(resp.body.Trim()) catch {
        return JobResult{ jobId: spec.jobId, status: String.From("timeout"), detail: 0 }
    }
    return JobResult{ jobId: spec.jobId, status: String.From("ok"), detail: val }
}

export RunAllJobs(sys: &System, baseUrl: &String, jobs: &List<JobSpec>, concurrency: i64): Error!List<JobResult> {
    var results = List<JobResult>.New(sys.alloc)
    if jobs.Len() == 0 {
        return results
    }

    var workers = concurrency
    if workers < 1 { workers = 1 }
    if workers > jobs.Len() { workers = jobs.Len() }

    var queue = try sys.tasks.Channel<JobSpec>(sys.alloc, jobs.Len())
    var out = try sys.tasks.Channel<JobResult>(sys.alloc, jobs.Len())

    for job in jobs.Slice() {
        try queue.Send(job)
    }
    queue.Close()

    try sys.tasks.Scope((scope: &TaskScope): Error!void => {
        var w: i64 = 0
        while w < workers {
            try scope.Spawn((): void => {
                while true {
                    let next = queue.Recv() catch { break }
                    let res = RunJob(sys, baseUrl, &next)
                    out.Send(res) catch { break }
                }
            })
            w += 1
        }
    })

    var i: i64 = 0
    while i < jobs.Len() {
        try results.Push(try out.Recv())
        i += 1
    }

    results.SortBy((a: &JobResult, b: &JobResult): i64 => a.jobId.Compare(&b.jobId))
    return results
}
