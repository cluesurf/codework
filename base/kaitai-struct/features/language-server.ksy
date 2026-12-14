# LSP (kaitai-struct / YAML KSY schema) resolves hover types and go-to-definition
meta:
  id: lsp_greeter
  endian: le
params:
  - id: name
    type: str
instances:
  greet:
    value: '"Hello, " + name + "!"'
  greeting_size:
    value: greet.length
