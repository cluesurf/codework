def code_point(letter: Char) -> U32:
  match letter:
    case Chr{code}:
      code

def main() -> U32 & U32:
  letter = 'A'
  omega = 'Ω'
  (code_point(letter), code_point(omega))
