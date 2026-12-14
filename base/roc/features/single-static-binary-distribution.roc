# Build a single self-contained native executable with zero external runtime:
# roc build --optimize --linker surgical --output hello hello.roc
app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.19.0/Hj-J_zxz7V9YurCSTFcFdu6cQJie4guzsPMUi5kBYUk.tar.br",
}

import pf.Stdout

main! : List Str => Result {} _
main! = |_args|
    Stdout.line!("Hello, Ada!")
