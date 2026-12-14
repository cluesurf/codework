# 07-concurrent-tasks in QuantoScript (bounded async worker pool)

from "stdlib/http.qs" import get_timeout
from "stdlib/async.qs" import spawn, await_all

func execute_job(base_url, job) {
    url = base_url + "/job/" + job["id"]
    try {
        response = get_timeout(url, job["timeout_ms"])
        if !response["ok"] && response["status"] == 0 {
            return {"id": job["id"], "kind": "timeout", "value": 0}
        }
        status = response["status"]
        if status != 200 {
            return {"id": job["id"], "kind": "http_error", "value": status}
        }
        body = response["body"].trimStart().trimEnd()
        return {"id": job["id"], "kind": "ok", "value": int(body)}
    } oops err {
        return {"id": job["id"], "kind": "timeout", "value": 0}
    }
}

func sort_results(results) {
    ordered = []
    index = 1
    while index <= len(results) {
        ordered.append(results[index])
        index = index + 1
    }
    outer = 2
    while outer <= len(ordered) {
        current = ordered[outer]
        inner = outer - 1
        while inner >= 1 && ordered[inner]["id"] > current["id"] {
            ordered[inner + 1] = ordered[inner]
            inner = inner - 1
        }
        ordered[inner + 1] = current
        outer = outer + 1
    }
    return ordered
}

func run_concurrent_jobs(base_url, jobs, concurrency) {
    worker_count = concurrency
    if worker_count < 1 {
        worker_count = 1
    }
    if worker_count > len(jobs) {
        worker_count = len(jobs)
    }

    state = {"cursor": 1}
    results = []
    repeat len(jobs) {
        results.append(null)
    }

    tasks = []
    worker = 1
    while worker <= worker_count {
        task = spawn(fn() -> {
            while true {
                slot = state["cursor"]
                if slot > len(jobs) {
                    return null
                }
                state["cursor"] = slot + 1
                results[slot] = execute_job(base_url, jobs[slot])
            }
        })
        tasks.append(task)
        worker = worker + 1
    }
    await_all(tasks)

    ordered = sort_results(results)
    lines = []
    completed = 0
    failed = 0
    checksum = 0

    index = 1
    while index <= len(ordered) {
        item = ordered[index]
        if item["kind"] == "ok" {
            completed = completed + 1
            checksum = checksum + item["value"]
            lines.append(item["id"] + " ok " + str(item["value"]))
        } maybe item["kind"] == "http_error" {
            failed = failed + 1
            lines.append(item["id"] + " http_error " + str(item["value"]))
        } else {
            failed = failed + 1
            lines.append(item["id"] + " timeout")
        }
        index = index + 1
    }

    lines.append("completed " + str(completed) + " failed " + str(failed) + " checksum " + str(checksum))
    return lines
}
