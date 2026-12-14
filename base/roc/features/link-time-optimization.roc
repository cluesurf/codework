# Compile with whole-program optimization and cross-module inlining:
# roc build --optimize main.roc
app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.19.0/Hj-J_zxz7V9YurCSTFcFdu6cQJie4guzsPMUi5kBYUk.tar.br",
}

import pf.Stdout
import MathUnit

# LLVM optimizes across module boundaries, folding `MathUnit.double_val(21)` to 42.
main! : List Str => Result {} _
main! = |_args|
    Stdout.line!(Num.to_str(MathUnit.double_val(21)))
