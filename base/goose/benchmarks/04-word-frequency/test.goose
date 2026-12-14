// CLI harness for 04-word-frequency in Goose.
import os;
import fs;
import code;

fn parse_i64(text: u8[:]) -> i64 {
    var value: i64 = 0;
    for i in 0..text.len {
        let ch = text[i];
        if ch >= 48 && ch <= 57 {
            value = value * 10 + ((ch - 48) as i64);
        }
    }
    return value;
}

fn main() {
    let cli_args = args();
    if cli_args.len < 2 {
        print("Usage: program <input_file> [top_n]");
        exit(1);
    }
    let input_path = cli_args[1];
    let top_n: i64 = if cli_args.len > 2 { parse_i64(cli_args[2]) } else { 10 };
    let data = fs.read_file(input_path);
    let result = count_word_frequencies(data);

    let limit = if top_n < result.unique_words { top_n } else { result.unique_words };
    for i in 0..limit {
        print(result.entries[i].word, " ", result.entries[i].count);
    }
    print("total ", result.total_words, " unique ", result.unique_words);
}
