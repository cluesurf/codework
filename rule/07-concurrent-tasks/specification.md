# 07. Concurrent tasks

Process a supplied list of jobs against a controlled local HTTP service with a bounded concurrency limit and per-job timeouts.

## Command-line interface

```text
<program> <base_url> <jobs_file> <concurrency>
```

- `base_url`: HTTP origin of the local test server (for example `http://127.0.0.1:41234`).
- `jobs_file`: UTF-8 text file with one job per non-empty, non-`#` line: `<job_id> <timeout_ms>`.
- `concurrency`: positive integer upper bound on simultaneous in-flight HTTP requests.

## Local service contract

For each job, issue `GET <base_url>/job/<job_id>`:

- HTTP `200`: response body is a trimmed decimal integer `<value>` -> record `ok <value>`.
- Non-200 HTTP status `<code>`: record `http_error <code>`.
- Request exceeding `<timeout_ms>` (or cancelled/timed out by client): record `timeout`.

## Required output

Sort all job results by `<job_id>` ascending (ASCII lexicographical order). Print one line per job followed by one summary line:

```text
<job_id> ok <value>
<job_id> http_error <status>
<job_id> timeout
...
completed <ok_count> failed <fail_count> checksum <sum_of_ok_values>
```

## Validation rules

1. Every job result and summary line must match expected outcomes exactly.
2. The controlled server observes peak simultaneous in-flight requests and verifies `max_in_flight <= concurrency` and (for multi-job runs with `concurrency >= 2`) `max_in_flight >= 2`.
