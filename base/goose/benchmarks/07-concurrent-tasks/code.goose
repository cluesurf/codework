// Authored from upstream Goose documentation awaiting maintainer execution verification.
// Bounded-concurrency HTTP job runner using isolated workers and typed message queues.

import http;
import thread;

struct JobRequest {
    job_id: u8[>..],
    timeout_ms: i64,
}

struct JobOutcome {
    job_id: u8[>..],
    status: i32, // 0 = ok, 1 = http_error, 2 = timeout
    detail: i64,
}

fn execute_single_job(base_url: u8[:], job: JobRequest) -> JobOutcome {
    let url = base_url + "/job/" + job.job_id;
    let resp = http.get(url, job.timeout_ms);
    if resp.timed_out || resp.transport_error {
        return JobOutcome { job.job_id, 2, 0 };
    }
    if resp.status_code != 200 {
        return JobOutcome { job.job_id, 1, resp.status_code as i64 };
    }
    let value = http.parse_trimmed_i64(resp.body);
    return JobOutcome { job.job_id, 0, value };
}

fn compare_ids(a: u8[:], b: u8[:]) -> i32 {
    let limit = if a.len < b.len { a.len } else { b.len };
    for i in 0..limit {
        if a[i] < b[i] { return -1; }
        if a[i] > b[i] { return 1; }
    }
    if a.len < b.len { return -1; }
    if a.len > b.len { return 1; }
    return 0;
}

fn run_jobs(base_url: u8[:], jobs: JobRequest[:], concurrency: i64) -> JobOutcome[>..] {
    var results: JobOutcome[>..] = [];
    if jobs.len == 0 {
        return results;
    }

    let worker_count = if concurrency < jobs.len { concurrency } else { jobs.len };
    let task_queue = thread.queue<JobRequest>(jobs.len);
    let result_queue = thread.queue<JobOutcome>(jobs.len);

    for i in 0..jobs.len {
        task_queue.send(jobs[i]);
    }
    task_queue.close();

    var workers: thread.Worker[>..] = [];
    for _ in 0..worker_count {
        workers.push(thread.spawn(base_url, task_queue, result_queue) {
            while let Some(job) = task_queue.recv() {
                result_queue.send(execute_single_job(base_url, job));
            }
        });
    }

    for i in 0..workers.len {
        workers[i].join();
    }
    result_queue.close();

    while let Some(outcome) = result_queue.recv() {
        results.push(outcome);
    }

    // Insertion sort by job_id ASCII ascending.
    for i in 1..results.len {
        let key = results[i];
        var j = i;
        while j > 0 && compare_ids(results[j - 1].job_id, key.job_id) > 0 {
            results[j] = results[j - 1];
            j = j - 1;
        }
        results[j] = key;
    }

    return results;
}
