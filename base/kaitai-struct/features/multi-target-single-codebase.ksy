# One schema compiles to multiple targets:
# kaitai-struct-compiler -t javascript -t rust -t python greeter.ksy
meta:
  id: greeter
  endian: le
params:
  - id: name
    type: str
instances:
  greet:
    value: '"Hello, " + name + "!"'
