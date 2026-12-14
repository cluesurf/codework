def stringLengthOrMinusOne(value as object) as int:
    text = value as string
    if text is not null:
        return text.Length
    return -1

print(stringLengthOrMinusOne("hello"))  # 5
print(stringLengthOrMinusOne(42))       # -1
