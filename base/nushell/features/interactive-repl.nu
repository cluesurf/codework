# Interactive Nushell REPL session (`nu`):
# > let x = 21
# > $x * 2
# 42

let statements = [
  "let x = 21"
  "print ($x * 2)"
]

let output = (^nu --no-config-file -c ($statements | str join "\n"))
print ($output | str trim)
