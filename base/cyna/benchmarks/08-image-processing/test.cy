import std.env;
import std.fs;
import std.fmt;
import code;

fn main(): i32 {
    const args: List<string> = std.env.args();
    if args.len() < 5 {
        print_string("usage: image-processing <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
        print_newline();
        return 1;
    }

    const in_path: string = args[1];
    const out_path: string = args[2];
    const out_w: i64 = std.fmt.parse_i64(args[3]) ?? 0;
    const out_h: i64 = std.fmt.parse_i64(args[4]) ?? 0;

    const raw: List<u8> = std.fs.read_bytes(in_path) catch {
        print_string("failed to read input ppm");
        print_newline();
        return 1;
    };

    const result: code.ProcessedImage = code.process_image(&raw, out_w, out_h) catch |err| {
        print_string(err);
        print_newline();
        return 1;
    };

    std.fs.write_bytes(out_path, &result.pgm_bytes) catch {
        print_string("failed to write output pgm");
        print_newline();
        return 1;
    };

    print_string(std.fmt.format(
        "dimensions {}x{} min {} max {} mean {:.4} sum {}",
        result.width,
        result.height,
        result.min_byte,
        result.max_byte,
        result.mean,
        result.sum
    ));
    print_newline();
    return 0;
}
