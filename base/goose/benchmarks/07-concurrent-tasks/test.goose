// CLI harness for 07-concurrent-tasks in Goose.
import os;
import fs;
import fmt;
import code;

fn strip_trailing_slashes(url: u8[:]) -> u8[:] {
    var end = url.len;
    while end > 0 && url[end - 1] == 47 {
        end = end - 1;
    }
    return url[0..end];
}

fn main() {
    let cli_args = args();
    if cli_args.len < 4 {
        print("Usage: program <base_url> <jobs_file> <concurrency>");
        exit(1);
    }
    let base_url = strip_trailing_slashes(cli_args[1]);
    let jobs_raw = fs.read_file(cli_args[2]);
    let parsed_conc = fmt.parse_i64(cli_args[3]);
    let concurrency = if parsed_conc < 1 { 1 } else { parsed_conc };

    var jobs: JobRequest[>..] = [];
    var line_start: i64 = 0;
    for i in 0..(jobs_raw.len + 1) {
        if i == jobs_raw.len || jobs_raw[i] == 10 {
            var s = line_start;
            var e = i;
            line_start = i + 1;
            while s < e && (jobs_raw[s] == 32 || jobs_raw[s] == 9 || jobs_raw[s] == 13) { s = s + 1; }
            while e > s && (jobs_raw[e - 1] == 32 || jobs_raw[e - 1] == 9 || jobs_raw[e - 1] == 13) { e = e - 1; }
            if s >= e || jobs_raw[s] == 35 { continue; }

            var split = s;
            while split < e && jobs_raw[split] != 32 && jobs_raw[split] != 9 { split = split + 1; }
            var t_start = split;
            while t_start < e && (jobs_raw[t_start] == 32 || jobs_raw[t_start] == 9) { t_start = t_start + 1; }
            if t_start < e {
                var id_buf: u8[>..] = [];
                for k in s..split { id_buf.push(jobs_raw[k]); }
                jobs.push(JobRequest { id_buf, fmt.parse_i64(jobs_raw[t_start..e]) });
            }
        }
    }

    let results = run_jobs(base_url, jobs, concurrency);
    var completed: i64 = 0;
    var failed: i64 = 0;
    var checksum: i64 = 0;

    for i in 0..results.len {
        let item = results[i];
        if item.status == 0 {
            completed = completed + 1;
            checksum = checksum + item.detail;
            print(item.job_id, " ok ", item.detail);
        } else if item.status == 1 {
            failed = failed + 1;
            print(item.job_id, " http_error ", item.detail);
        } else {
            failed = failed + 1;
            print(item.job_id, " timeout");
        }
    }
    print("completed ", completed, " failed ", failed, " checksum ", checksum);
}
