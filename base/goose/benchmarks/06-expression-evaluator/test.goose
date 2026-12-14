// CLI harness for 06-expression-evaluator in Goose.
import os;
import fs;
import fmt;
import math;
import code;

fn trim_slice(line: u8[:]) -> u8[:] {
    var start: i64 = 0;
    var end = line.len;
    while start < end && (line[start] == 32 || line[start] == 9 || line[start] == 13) {
        start = start + 1;
    }
    while end > start && (line[end - 1] == 32 || line[end - 1] == 9 || line[end - 1] == 13) {
        end = end - 1;
    }
    return line[start..end];
}

fn main() {
    let cli_args = args();
    if cli_args.len < 2 {
        print("Usage: program <input_file>");
        exit(1);
    }
    let raw = fs.read_file(cli_args[1]);
    var line_start: i64 = 0;
    for i in 0..(raw.len + 1) {
        if i == raw.len || raw[i] == 10 {
            let line = trim_slice(raw[line_start..i]);
            line_start = i + 1;
            if line.len == 0 || line[0] == 35 {
                continue;
            }
            let res = evaluate_line(line);
            match res {
                EvalResult.Ok(val) => {
                    let normalized = if math.abs(val) < 1e-12 { 0.0 } else { val };
                    print("ok ", fmt.fixed(normalized, 6));
                },
                EvalResult.Err(tag) => {
                    print("error ", tag);
                },
            }
        }
    }
}
