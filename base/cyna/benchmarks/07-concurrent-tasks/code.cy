import std.fmt;
import std.http;
import std.thread;

struct Job {
    id: string;
    timeout_ms: i64;
}

union Outcome {
    ok: i64;
    http_error: i32;
    timeout: void;
}

struct JobResult {
    id: string;
    outcome: Outcome;
}

fn execute_job(base_url: string, job: &Job): JobResult {
    const url: string = std.fmt.format("{}/job/{}", base_url, job.id);
    const resp: std.http.Response = std.http.get_timeout(url, job.timeout_ms) catch {
        return JobResult{ id: job.id, outcome: Outcome.timeout{} };
    };
    if resp.status != 200 {
        return JobResult{ id: job.id, outcome: Outcome.http_error(resp.status) };
    }
    const parsed: ?i64 = std.fmt.parse_i64(resp.body.trim());
    if parsed == none {
        return JobResult{ id: job.id, outcome: Outcome.timeout{} };
    }
    return JobResult{ id: job.id, outcome: Outcome.ok(parsed!) };
}

fn run_jobs(base_url: string, jobs: &List<Job>, concurrency: i64): List<JobResult> {
    const worker_count: i64 = if concurrency < 1 { 1 } else if concurrency > jobs.len() { jobs.len() } else { concurrency };
    var results: List<JobResult> = List<JobResult>.with_capacity(jobs.len());
    if worker_count == 0 {
        return results;
    }

    var pool: std.thread.Pool = std.thread.Pool.new(worker_count);
    var handles: List<std.thread.Handle<JobResult>> = List<std.thread.Handle<JobResult>>.with_capacity(jobs.len());
    for job in jobs {
        const job_copy: Job = Job{ id: job.id, timeout_ms: job.timeout_ms };
        handles.push(pool.spawn(fn(): JobResult {
            return execute_job(base_url, &job_copy);
        }));
    }

    for h in handles {
        results.push(h.join());
    }

    results.sort_by(fn(a: &JobResult, b: &JobResult): i32 {
        return a.id.compare(b.id);
    });
    return results;
}
