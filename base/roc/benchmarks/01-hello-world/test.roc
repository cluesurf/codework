app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.Stdout
import pf.OsStr exposing [OsStr]
import code

main! : List(OsStr) => Try({}, _)
main! = |_args| {
    Stdout.line!(code.greeting)
}
