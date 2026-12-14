def check_row(a, limit):
  bend b = 0:
    when b <= limit:
      return check_pair(a, b) & fork(b + 1)
    else:
      return 1

def main:
  limit = 16
  bend a = 0:
    when a <= limit:
      return check_row(a, limit) & fork(a + 1)
    else:
      return 1
