use std::io;
use std::env;
use std::fs;
use std::fmt;
use code;

fn main() {
    let arguments: [str] = env::args();
    let input_path = arguments[1];
    let output_path = arguments[2];
    let output_width = fmt::parse_int(arguments[3]);
    let output_height = fmt::parse_int(arguments[4]);

    let raw = fs::read_bytes(input_path);
    let result = code::process_image(&raw, output_width, output_height);
    fs::write_bytes(output_path, &result.pgm_bytes);

    io::println(
        "dimensions "
        + fmt::int_to_str(output_width)
        + "x"
        + fmt::int_to_str(output_height)
        + " min "
        + fmt::int_to_str(result.minimum_byte)
        + " max "
        + fmt::int_to_str(result.maximum_byte)
        + " mean "
        + fmt::fixed(result.mean, 4)
        + " sum "
        + fmt::int_to_str(result.pixel_sum)
    );
}
