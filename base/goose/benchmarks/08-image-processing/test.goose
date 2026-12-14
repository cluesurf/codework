// CLI harness for 08-image-processing in Goose.
import os;
import fs;
import fmt;
import code;

fn main() {
    let cli_args = args();
    if cli_args.len < 5 {
        print("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
        exit(1);
    }
    let input_path = cli_args[1];
    let output_path = cli_args[2];
    let out_w = fmt.parse_i64(cli_args[3]);
    let out_h = fmt.parse_i64(cli_args[4]);
    let raw = fs.read_file(input_path);
    let result = process_image(raw, out_w, out_h);
    fs.write_file(output_path, result.pgm_bytes);

    print(
        "dimensions ",
        result.width,
        "x",
        result.height,
        " min ",
        result.min_byte,
        " max ",
        result.max_byte,
        " mean ",
        fmt.fixed(result.mean, 4),
        " sum ",
        result.sum,
    );
}
