import std.env;
import std.fs;
import std.fmt;
import code;

fn main(): i32 {
    const args: List<string> = std.env.args();
    if args.len() < 4 {
        print_string("usage: concurrent-tasks <base_url> <jobs_file> <concurrency>");
        print_newline();
        return 1;
    }

    const base_url: string = args[1];
    const concurrency: i64 = std.fmt.parse_i64(args[3]) ?? 1;
    const text: string = std.fs.read_text(args[2]) catch {
        print_string("failed to read jobs file");
        print_newline();
        return 1;
    };

    var jobs: List<code.Job> = List<code.Job>.new();
    for raw_line in text.lines() {
        const trimmed: string = raw_line.trim();
        if trimmed.len() == 0 || trimmed.starts_with("#") {
            continue;
        }
        const parts: List<string> = trimmed.split_whitespace();
        if parts.len() >= 2 {
            const timeout_ms: i64 = std.fmt.parse_i64(parts[1]) ?? 1000;
            jobs.push(code.Job{ id: parts[0], timeout_ms: timeout_ms });
        }
    }

    const results: List<code.JobResult> = code.run_jobs(base_url, &jobs, concurrency);
    var completed: i64 = 0;
    var failed: i64 = 0;
    var checksum: i64 = 0;

    for item in results {
        switch item.outcome {
            case code.Outcome.ok(val): {
                print_string(std.fmt.format("{} ok {}", item.id, val));
                print_newline();
                completed = completed + 1;
                checksum = checksum + val;
            }
            case code.Outcome.http_error(status): {
                print_string(std.fmt.format("{} http_error {}", item.id, status));
                print_newline();
                failed = failed + 1;
            }
            case code.Outcome.timeout: {
                print_string(std.fmt.format("{} timeout", item.id));
                print_newline();
                failed = failed + 1;
            }
        }
    }

    print_string(std.fmt.format("completed {} failed {} checksum {}", completed, failed, checksum));
    print_newline();
    return 0;
}
