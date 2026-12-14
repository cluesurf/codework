# Execute directly without a prior compile step: bend run-rs hello.bend
def main:
  with IO:
    * <- IO/print("Hello, Ada!\n")
    return wrap(0)
