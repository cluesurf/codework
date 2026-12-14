def first_char(text):
  match text:
    case String/Cons:
      return text.head
    case String/Nil:
      return 0

def main:
  greeting = "Hello, \"world\"\n"
  return (greeting, first_char(greeting))
