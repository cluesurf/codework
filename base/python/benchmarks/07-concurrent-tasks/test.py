import importlib.util
import os
import sys


def _load_solution():
    path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "code.py")
    spec = importlib.util.spec_from_file_location("benchmark_code", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main() -> None:
    if len(sys.argv) < 4:
        sys.stderr.write("Usage: test.py <base_url> <jobs_file> <concurrency>\n")
        sys.exit(1)

    solution = _load_solution()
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

    results = solution.run_jobs(base_url, jobs, concurrency)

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
