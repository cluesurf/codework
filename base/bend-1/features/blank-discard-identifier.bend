def second_value(pair):
  (_, second) = pair
  return second

def main:
  return second_value(("ignored", 42))
