import std.env;
import std.fs;
import std.fmt;
import code;

fn main(): i32 {
    const args: List<string> = std.env.args();
    if args.len() < 2 {
        print_string("usage: expression-evaluator <input_file>");
        print_newline();
        return 1;
    }

    const content: string = std.fs.read_text(args[1]) catch {
        print_string("failed to read expression file");
        print_newline();
        return 1;
    };

    for raw_line in content.lines() {
        const trimmed: string = raw_line.trim();
        if trimmed.len() == 0 || trimmed.starts_with("#") {
            continue;
        }
        const val: f64 = code.evaluate_line(trimmed) catch |err| {
            print_string(std.fmt.format("error {}", code.error_tag(err)));
            print_newline();
            continue;
        };
        print_string(std.fmt.format("ok {:.6}", val));
        print_newline();
    }
    return 0;
}
