# Transpile typed Bend 2 source into readable C code and execute the binary:
#   bend gen-c source-to-source-transpilation.bend -o greet.c
#   cc -O3 greet.c -o greet && ./greet
def greet(name: String) -> String:
  "Hello, " ++ name ++ "!"

def main() -> String:
  greet("Ada")
