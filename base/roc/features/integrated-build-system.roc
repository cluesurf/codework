# Build the standalone `greet-cli` executable directly with:
# roc build --output greet-cli main.roc
app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.19.0/Hj-J_zxz7V9YurCSTFcFdu6cQJie4guzsPMUi5kBYUk.tar.br",
}

import pf.Stdout

main! : List Str => Result {} _
main! = |_args|
    Stdout.line!("Hello from greet-cli!")
