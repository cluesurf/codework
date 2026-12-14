def sample_list():
  return IntList/Cons {
    head: 1,
    tail: IntList/Cons {
      head: 4,
      tail: IntList/Cons {
        head: 7,
        tail: IntList/Nil
      }
    }
  }

def main:
  sample = sample_list()
  bend x = 0:
    when x <= 10:
      return check_insert_case(x, sample, 10) & fork(x + 1)
    else:
      return 1
