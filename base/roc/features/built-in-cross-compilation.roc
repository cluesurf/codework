# Cross-compile from one host without installing an external sysroot:
# roc build --target linux-x64 hello.roc
# roc build --target macos-arm64 hello.roc
app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.19.0/Hj-J_zxz7V9YurCSTFcFdu6cQJie4guzsPMUi5kBYUk.tar.br",
}

import pf.Stdout

main! : List Str => Result {} _
main! = |_args|
    Stdout.line!("Hello, Ada!")
