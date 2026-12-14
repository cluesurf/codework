# Nushell compiles commands into portable register-based IR bytecode
# and executes them inside its built-in IR evaluator.
def hello []: nothing -> nothing {
  print "Hello, Ada!"
}

let bytecode = (view ir hello)
print ($bytecode | lines | first 5 | str join "\n")

hello
