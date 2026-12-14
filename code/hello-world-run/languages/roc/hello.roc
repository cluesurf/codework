app [main] { pf: platform "https://github.com/roc-lang/basic-cli/releases/latest/download/basic-cli.tar.br" }

import pf.Stdout

main =
    Stdout.line "Hello, World!"
