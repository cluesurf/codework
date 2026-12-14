def count_to_two():
  base = 10
  next = base + 5
  # Bindings are immutable by default; state advances through pure bend loops
  bend counter = 0:
    when counter < 2:
      return fork(counter + 1)
    else:
      return (base, next, counter)

def main:
  return count_to_two()
