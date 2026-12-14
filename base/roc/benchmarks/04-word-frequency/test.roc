app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.File
import pf.Stdout
import pf.Stderr
import pf.OsStr exposing [OsStr]
import code

main! : List(OsStr) => Try({}, _)
main! = |args| {
    input_path = match List.get(args, 0) {
        Ok(arg) => OsStr.display(arg)
        Err(_) => {
            Stderr.line!("Usage: main <input_file> [top_n]")?
            return Err(Exit(1, "missing input_file"))
        }
    }
    top_n = match List.get(args, 1) {
        Ok(arg) =>
            match Str.to_i64(OsStr.display(arg)) {
                Ok(n) => if n < 0 { 0u64 } else { Num.to_u64(n) }
                Err(_) => 10u64
            }
        Err(_) => 10u64
    }

    bytes = File.read_bytes!(input_path)?
    (sorted, total_words, unique_words) = code.count_words(bytes)

    top_entries = List.take_first(sorted, top_n)
    var $lines = List.map(top_entries, |(word, count)| "${word} ${Num.to_str(count)}")
    $lines = List.append($lines, "total ${Num.to_str(total_words)} unique ${Num.to_str(unique_words)}")
    Stdout.line!(Str.join_with($lines, "\n"))
}
