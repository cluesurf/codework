/**
 * Compiled into portable .qlo bytecode via `codeql query compile hello.ql`
 * and evaluated on the CodeQL virtual machine.
 */
bindingset[name]
string hello(string name) {
  result = "Hello, " + name + "!"
}

select hello("Ada")
