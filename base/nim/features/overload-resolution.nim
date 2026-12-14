proc describe(value: int): string =
  "int: " & $value

proc describe(value: string): string =
  "text: " & value

proc describe(first, second: int): string =
  "pair: " & $(first + second)

echo describe(42)
echo describe("hi")
echo describe(3, 4)
