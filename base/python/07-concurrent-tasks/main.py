from concurrent.futures import ThreadPoolExecutor
import socket
import sys
import urllib.error
import urllib.parse
import urllib.request


def run_job(base_url: str, job_id: str, timeout_ms: int) -> tuple[str, str, int]:
    endpoint = f"{base_url}/job/{urllib.parse.quote(job_id, safe='')}"
    opener = urllib.request.build_opener(urllib.request.ProxyHandler({}))
    try:
        with opener.open(endpoint, timeout=timeout_ms / 1000.0) as response:
            status = response.status
            body = response.read().decode("utf-8").strip()
            if status != 200:
                return (job_id, "http_error", status)
            return (job_id, "ok", int(body))
    except urllib.error.HTTPError as err:
        code = err.code
        err.close()
        return (job_id, "http_error", code)
    except (TimeoutError, socket.timeout, urllib.error.URLError, OSError):
        return (job_id, "timeout", 0)


def main() -> None:
    if len(sys.argv) < 4:
        sys.stderr.write("Usage: main.py <base_url> <jobs_file> <concurrency>\n")
        sys.exit(1)

    base_url = sys.argv[1].rstrip("/")
    jobs_path = sys.argv[2]
    concurrency = max(1, int(sys.argv[3]))

    jobs: list[tuple[str, int]] = []
    with open(jobs_path, "r", encoding="utf-8") as handle:
        for raw in handle:
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            parts = line.split()
            if len(parts) >= 2:
                jobs.append((parts[0], int(parts[1])))

    results: list[tuple[str, str, int]] = []
    if jobs:
        worker_count = min(concurrency, len(jobs))
        with ThreadPoolExecutor(max_workers=worker_count) as executor:
            futures = [
                executor.submit(run_job, base_url, job_id, timeout_ms)
                for job_id, timeout_ms in jobs
            ]
            for future in futures:
                results.append(future.result())

    results.sort(key=lambda item: item[0])

    completed = 0
    failed = 0
    checksum = 0
    lines: list[str] = []

    for job_id, status, detail in results:
        if status == "ok":
            completed += 1
            checksum += detail
            lines.append(f"{job_id} ok {detail}")
        elif status == "http_error":
            failed += 1
            lines.append(f"{job_id} http_error {detail}")
        else:
            failed += 1
            lines.append(f"{job_id} timeout")

    lines.append(f"completed {completed} failed {failed} checksum {checksum}")
    sys.stdout.write("\n".join(lines) + "\n")


if __name__ == "__main__":
    main()
