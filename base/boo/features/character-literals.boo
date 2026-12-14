def codePoint(character as char) as int:
    return cast(int, character)

# Boo compiles char('x') literals directly into System.Char constants.
letter = char('A')
omega = char('Ω')

print("$(letter) -> $(codePoint(letter))")  # A -> 65
print("$(omega) -> $(codePoint(omega))")    # Ω -> 937
print(letter isa char)                      # true
