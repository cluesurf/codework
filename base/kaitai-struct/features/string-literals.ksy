meta:
  id: string_literal_demo
  endian: le
instances:
  greeting:
    value: '"Hello, \"world\"\n"'
  greeting_length:
    value: greeting.length
  ends_with_newline:
    value: greeting.substring(greeting.length - 1, greeting.length) == "\n"
