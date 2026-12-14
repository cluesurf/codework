import std.env;
import std.fs;
import std.fmt;
import code;

fn main(): i32 {
    const args: List<string> = std.env.args();
    if args.len() < 2 {
        print_string("usage: word-frequency <input_file> [top_n]");
        print_newline();
        return 1;
    }

    var top_n: i64 = 10;
    if args.len() > 2 {
        const parsed: ?i64 = std.fmt.parse_i64(args[2]);
        if parsed != none {
            top_n = parsed!;
        }
    }

    const bytes: List<u8> = std.fs.read_bytes(args[1]) catch {
        print_string("failed to read input file");
        print_newline();
        return 1;
    };

    const stats: code.WordStats = code.count_words(&bytes);
    const limit: i64 = if top_n < stats.unique_words { top_n } else { stats.unique_words };
    var i: i64 = 0;
    while i < limit {
        const entry: &code.WordEntry = &stats.entries[i];
        print_string(std.fmt.format("{} {}", entry.word, entry.count));
        print_newline();
        i = i + 1;
    }

    print_string(std.fmt.format("total {} unique {}", stats.total_words, stats.unique_words));
    print_newline();
    return 0;
}
