re 0.1 compact
// CLI harness for 07-concurrent-tasks in Revia.

unit @concurrent_tasks_cli

import @concurrent_tasks from "./code.re"

cap @args: process.args@0.1.0
cap @fs: fs.read@0.1.0
cap @http: net.http@0.1.0
cap @stdout: process.stdout@0.1.0

fn @main() -> process.status {
  %argv = @args.list()
  %raw_url = match list.get_opt(%argv, 1) {
    ok(%u) => %u
    err(_) => return process.exit(1)
  }
  %jobs_path = match list.get_opt(%argv, 2) {
    ok(%p) => %p
    err(_) => return process.exit(1)
  }
  %concurrency = match list.get_opt(%argv, 3) {
    ok(%raw) => match int.parse(%raw) {
      ok(%n) => if %n < 1 { 1 } else { %n }
      err(_) => 4
    }
    err(_) => 4
  }

  %base_url = text.trim_end(%raw_url, "/")
  %jobs_text = match @fs.read_utf8(%jobs_path) {
    ok(%t) => %t
    err(_) => return process.exit(1)
  }

  %jobs = list.empty()
  for %raw in text.lines(%jobs_text) {
    %line = text.trim(%raw)
    if text.length(%line) == 0 || text.starts_with(%line, "#") { continue }
    %parts = text.split_whitespace(%line)
    if list.length(%parts) >= 2 {
      %timeout_ms = match int.parse(list.get(%parts, 1)) {
        ok(%ms) => %ms
        err(_) => 1000
      }
      %jobs = list.push(%jobs, @concurrent_tasks.JobRequest {
        id: list.get(%parts, 0),
        timeout_ms: %timeout_ms
      })
    }
  }

  %results = @concurrent_tasks.run_jobs(@http, %base_url, %jobs, %concurrency)
  %completed = 0
  %failed = 0
  %checksum = 0

  for %item in %results {
    if %item.status == "ok" {
      %completed = %completed + 1
      %checksum = %checksum + %item.detail
      %w = @stdout.write(text.format("{} ok {}\n", %item.id, %item.detail))
    } else if %item.status == "http_error" {
      %failed = %failed + 1
      %w = @stdout.write(text.format("{} http_error {}\n", %item.id, %item.detail))
    } else {
      %failed = %failed + 1
      %w = @stdout.write(text.format("{} timeout\n", %item.id))
    }
  }

  %final = @stdout.write(text.format("completed {} failed {} checksum {}\n", %completed, %failed, %checksum))
  return match %final {
    ok(_) => process.exit(0)
    err(_) => process.exit(1)
  }
}
