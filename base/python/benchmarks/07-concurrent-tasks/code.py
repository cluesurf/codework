from concurrent.futures import ThreadPoolExecutor
import socket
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


def run_jobs(
    base_url: str, jobs: list[tuple[str, int]], concurrency: int
) -> list[tuple[str, str, int]]:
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
    return results
