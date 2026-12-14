# Compile directly to a standalone native binary via HVM C backend:
#   bend gen-c native-compilation.bend -o hello.c
#   cc -O3 hello.c -o hello && ./hello
def main() -> String:
  "Hello, Ada!"
