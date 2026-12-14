/**
 * Returns a greeting for `name`.
 * Served with hover types and definitions by `codeql execute language-server`.
 */
bindingset[name]
string greet(string name) {
  result = "Hello, " + name + "!"
}

select greet("Ada")
