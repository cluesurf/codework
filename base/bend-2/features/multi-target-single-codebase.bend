# Compile the same Bend 2 source to CPU C/native and GPU CUDA runtimes:
#   bend run-c multi-target-single-codebase.bend
#   bend run-cu multi-target-single-codebase.bend
def greet(name: String) -> String:
  "Hello, " ++ name ++ "!"

def main() -> String:
  greet("Ada")
