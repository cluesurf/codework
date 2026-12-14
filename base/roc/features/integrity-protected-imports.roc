# Every URL package import embeds a BLAKE3 content hash in its archive filename;
# Roc validates the hash before compiling and rejects tampered downloads.
app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.19.0/Hj-J_zxz7V9YurCSTFcFdu6cQJie4guzsPMUi5kBYUk.tar.br",
    constants: "https://example.org/releases/42abc9f8e1d70a3c5b2f8d9e6a1c4b7f0e2d5a8c9b1.tar.br",
}

import pf.Stdout
import constants.Values exposing [answer]

main! : List Str => Result {} _
main! = |_args|
    Stdout.line!(Num.to_str(answer))
