from "code.qs" import run_concurrent_jobs

arguments = args()
base_url = arguments[1]
jobs_path = arguments[2]
concurrency = int(arguments[3])

content = read_file(jobs_path)
raw_lines = content.split("\n")
jobs = []

index = 1
while index <= len(raw_lines) {
    trimmed = raw_lines[index].trimStart().trimEnd()
    if len(trimmed) > 0 && !trimmed.startsWith("#") {
        parts = trimmed.split(" ")
        clean = []
        p = 1
        while p <= len(parts) {
            if len(parts[p]) > 0 {
                clean.append(parts[p])
            }
            p = p + 1
        }
        jobs.append({"id": clean[1], "timeout_ms": int(clean[2])})
    }
    index = index + 1
}

output = run_concurrent_jobs(base_url, jobs, concurrency)
line_index = 1
while line_index <= len(output) {
    print(output[line_index])
    line_index = line_index + 1
}
