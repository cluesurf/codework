# Compile to standalone native C binary: bend gen-c hello.bend -o hello.c
def main:
  with IO:
    * <- IO/print("Hello, Ada!\n")
    return wrap(0)
