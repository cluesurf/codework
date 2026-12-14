# Compile to JavaScript: kaitai-struct-compiler -t javascript greeter.ksy
meta:
  id: greeter
  endian: le
params:
  - id: name
    type: str
instances:
  greet:
    value: '"Hello, " + name + "!"'
