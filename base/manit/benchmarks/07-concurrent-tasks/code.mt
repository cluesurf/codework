// 07-concurrent-tasks in ManiT (three-state Result<int, int> = Ok | Unknown(timeout) | Err(http))

use std::fmt;
use std::net;
use std::thread;

struct JobSpec {
    identifier: str,
    timeout_milliseconds: int,
}

struct JobResult {
    identifier: str,
    outcome: Result<int, int>,
}

fn execute_job(base_url: str, job: &JobSpec) -> JobResult {
    let url = base_url + "/job/" + job.identifier;
    match net::http_get(url, job.timeout_milliseconds) {
        Ok(response) => {
            if response.status != 200 {
                return JobResult { identifier: job.identifier, outcome: Err(response.status) };
            }
            let value = fmt::parse_int(response.body.trim());
            return JobResult { identifier: job.identifier, outcome: Ok(value) };
        }
        Unknown(_) => {
            return JobResult { identifier: job.identifier, outcome: Unknown("timeout") };
        }
        Err(_) => {
            return JobResult { identifier: job.identifier, outcome: Unknown("timeout") };
        }
    }
}

fn sort_results(results: [JobResult]) -> [JobResult] {
    let mut ordered = results.clone();
    let mut outer = 1;
    while outer < ordered.len() {
        let current = ordered[outer];
        let mut inner = outer - 1;
        while inner >= 0 && ordered[inner].identifier > current.identifier {
            ordered[inner + 1] = ordered[inner];
            inner = inner - 1;
        }
        ordered[inner + 1] = current;
        outer = outer + 1;
    }
    return ordered;
}

fn run_concurrent_jobs(base_url: str, jobs: [JobSpec], concurrency: int) -> [str] {
    let job_count = jobs.len();
    let mut worker_count = concurrency;
    if worker_count < 1 {
        worker_count = 1;
    }
    if worker_count > job_count {
        worker_count = job_count;
    }

    let mut results: [JobResult] = [];
    let mut init = 0;
    while init < job_count {
        results.push(JobResult { identifier: "", outcome: Unknown("pending") });
        init = init + 1;
    }

    let cursor = thread::AtomicInt::new(0);
    let mut handles: [thread::Handle] = [];
    let mut worker = 0;
    while worker < worker_count {
        let handle = thread::spawn(|| {
            while True == True {
                let index = cursor.fetch_add(1);
                if index >= job_count {
                    break;
                }
                results[index] = execute_job(base_url, &jobs[index]);
            }
        });
        handles.push(handle);
        worker = worker + 1;
    }
    for handle in handles {
        handle.join();
    }

    let ordered = sort_results(results);
    let mut lines: [str] = [];
    let mut completed_count = 0;
    let mut failed_count = 0;
    let mut checksum = 0;

    for item in ordered {
        match item.outcome {
            Ok(value) => {
                completed_count = completed_count + 1;
                checksum = checksum + value;
                lines.push(item.identifier + " ok " + fmt::int_to_str(value));
            }
            Unknown(_) => {
                failed_count = failed_count + 1;
                lines.push(item.identifier + " timeout");
            }
            Err(status) => {
                failed_count = failed_count + 1;
                lines.push(item.identifier + " http_error " + fmt::int_to_str(status));
            }
        }
    }

    lines.push(
        "completed "
        + fmt::int_to_str(completed_count)
        + " failed "
        + fmt::int_to_str(failed_count)
        + " checksum "
        + fmt::int_to_str(checksum)
    );
    return lines;
}
