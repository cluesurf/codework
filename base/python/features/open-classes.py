class Integer(int):
    __slots__ = ()


four = Integer(4)
seven = Integer(7)


def is_even_number(self: Integer) -> bool:
    return self % 2 == 0


# Python-defined classes remain open at runtime; built-in C int is immutable.
Integer.is_even_number = is_even_number

print(four.is_even_number())
print(seven.is_even_number())
