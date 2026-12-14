# Compile to portable Agentica bytecode and execute on the bundled VM:
#   agentica build hello.agc -o hello.agcb
#   agentica run hello.agcb
def hello() -> String
  "Hello, Ada!"
end

def main() -> Void
  puts(hello())
end
