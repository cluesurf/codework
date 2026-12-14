// CLI harness for 05-matrix-multiplication in Goose.
import os;
import fs;
import fmt;
import code;

fn next_token(data: u8[:], cursor: i64) -> (u8[:], i64) {
    var i = cursor;
    while i < data.len && (data[i] == 32 || data[i] == 9 || data[i] == 10 || data[i] == 13) {
        i = i + 1;
    }
    let start = i;
    while i < data.len && data[i] != 32 && data[i] != 9 && data[i] != 10 && data[i] != 13 {
        i = i + 1;
    }
    return (data[start..i], i);
}

fn main() {
    let cli_args = args();
    if cli_args.len < 2 {
        print("Usage: program <input_file>");
        exit(1);
    }
    let raw = fs.read_file(cli_args[1]);
    var cursor: i64 = 0;

    let (size_tok, next_pos) = next_token(raw, cursor);
    cursor = next_pos;
    let size = fmt.parse_i64(size_tok);
    let count = size * size;

    var matrix_a: f64[>..] = [];
    for _ in 0..count {
        let (tok, pos) = next_token(raw, cursor);
        cursor = pos;
        matrix_a.push(fmt.parse_f64(tok));
    }

    var matrix_b: f64[>..] = [];
    for _ in 0..count {
        let (tok, pos) = next_token(raw, cursor);
        cursor = pos;
        matrix_b.push(fmt.parse_f64(tok));
    }

    let result = multiply_matrices(size, matrix_a, matrix_b);
    print("size ", result.size);
    print("trace ", fmt.fixed(result.trace, 6));
    print("sum ", fmt.fixed(result.sum, 6));
    print(
        "corners ",
        fmt.fixed(result.corner_first, 6),
        " ",
        fmt.fixed(result.corner_mid, 6),
        " ",
        fmt.fixed(result.corner_last, 6),
    );
}
