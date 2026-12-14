def classify_sign(n):
  if n > +0:
    return "positive"
  elif n == +0:
    return "zero"
  else:
    return "negative"

def main:
  return (classify_sign(+7), classify_sign(+0), classify_sign(-3))
