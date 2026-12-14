from std.sys import argv
from code import run_jobs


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

    var results = run_jobs(base_url, content, concurrency)

    var completed = 0
    var failed = 0
    var checksum = 0
    var out = String()

    for res in results:
        var job_id = String(res[0])
        var status = String(res[1])
        var detail = Int(py=res[2])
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
