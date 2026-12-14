import std.env;
import std.fs;
import std.fmt;
import code;

fn main(): i32 {
    const args: List<string> = std.env.args();
    if args.len() < 2 {
        print_string("usage: matrix-multiplication <input_file>");
        print_newline();
        return 1;
    }

    const content: string = std.fs.read_text(args[1]) catch {
        print_string("failed to read matrix file");
        print_newline();
        return 1;
    };

    const tokens: List<string> = content.split_whitespace();
    const n: i64 = std.fmt.parse_i64(tokens[0])!;
    const count: i64 = n * n;

    var a: List<f64> = List<f64>.with_capacity(count);
    var b: List<f64> = List<f64>.with_capacity(count);
    var i: i64 = 0;
    while i < count {
        a.push(std.fmt.parse_f64(tokens[1 + i])!);
        i = i + 1;
    }
    var j: i64 = 0;
    while j < count {
        b.push(std.fmt.parse_f64(tokens[1 + count + j])!);
        j = j + 1;
    }

    const res: code.MatrixSummary = code.multiply_matrices(n, &a, &b);
    print_string(std.fmt.format("size {}", res.size));
    print_newline();
    print_string(std.fmt.format("trace {:.6}", res.trace));
    print_newline();
    print_string(std.fmt.format("sum {:.6}", res.sum));
    print_newline();
    print_string(std.fmt.format("corners {:.6} {:.6} {:.6}", res.c00, res.cmid, res.clast));
    print_newline();
    return 0;
}
