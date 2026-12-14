from std.sys import argv
from std.python import Python


fn main() raises:
    var args = argv()
    if len(args) < 4:
        raise Error("Usage: program <base_url> <jobs_file> <concurrency>")

    var base_url = String(args[1].rstrip("/"))
    var jobs_path = String(args[2])
    var concurrency = atol(args[3])
    if concurrency < 1:
        concurrency = 1

    var content: String
    with open(jobs_path, "r") as handle:
        content = handle.read()

    var builtins = Python.import_module("builtins")
    var futures = Python.import_module("concurrent.futures")
    var urllib_req = Python.import_module("urllib.request")
    var urllib_err = Python.import_module("urllib.error")
    var urllib_parse = Python.import_module("urllib.parse")

    var py_jobs = builtins.list()
    var raw_lines = content.split("\n")
    for i in range(len(raw_lines)):
        var line = String(raw_lines[i].strip())
        if len(line) == 0 or line.startswith("#"):
            continue
        var parts = line.split()
        if len(parts) >= 2:
            var job_id = String(parts[0])
            var timeout_ms = atol(parts[1])
            py_jobs.append(builtins.tuple(Python.list(job_id, timeout_ms)))

    var runner_code = """
import socket
import urllib.error
import urllib.parse
import urllib.request

def execute_job(base_url, job_id, timeout_ms):
    endpoint = base_url + "/job/" + urllib.parse.quote(job_id, safe="")
    opener = urllib.request.build_opener(urllib.request.ProxyHandler({}))
    try:
        with opener.open(endpoint, timeout=timeout_ms / 1000.0) as resp:
            status = resp.status
            body = resp.read().decode("utf-8").strip()
            if status != 200:
                return (job_id, "http_error", int(status))
            return (job_id, "ok", int(body))
    except urllib.error.HTTPError as err:
        code = int(err.code)
        err.close()
        return (job_id, "http_error", code)
    except (TimeoutError, socket.timeout, urllib.error.URLError, OSError, ValueError):
        return (job_id, "timeout", 0)
"""
    var ns = builtins.dict()
    _ = builtins.exec(runner_code, ns)
    var execute_job = ns["execute_job"]

    var results = builtins.list()
    var job_count = Int(builtins.len(py_jobs))
    if job_count > 0:
        var worker_count = concurrency if concurrency < job_count else job_count
        var executor = futures.ThreadPoolExecutor(max_workers=worker_count)
        var pending = builtins.list()
        for item in py_jobs:
            var fut = executor.submit(execute_job, base_url, item[0], item[1])
            pending.append(fut)
        for fut in pending:
            results.append(fut.result())
        executor.shutdown(wait=True)

    _ = results.sort()

    var completed = 0
    var failed = 0
    var checksum = 0
    var out = String()

    for res in results:
        var job_id = String(res[0])
        var status = String(res[1])
        var detail = Int(res[2])
        if status == "ok":
            completed += 1
            checksum += detail
            out += job_id + " ok " + String(detail) + "\n"
        elif status == "http_error":
            failed += 1
            out += job_id + " http_error " + String(detail) + "\n"
        else:
            failed += 1
            out += job_id + " timeout\n"

    out += (
        "completed "
        + String(completed)
        + " failed "
        + String(failed)
        + " checksum "
        + String(checksum)
    )
    print(out)
