proc classifySign(n: int): string =
  if n > 0:
    "positive"
  elif n == 0:
    "zero"
  else:
    "negative"

echo classifySign(5)
echo classifySign(0)
echo classifySign(-2)
