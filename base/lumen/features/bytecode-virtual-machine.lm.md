# Compiled to LIR register bytecode and executed by the Lumen VM:
#   lumen build hello.lm.md --emit lir
#   lumen run hello.lm.md
cell hello() -> String
  return "Hello, Ada!"
end

cell main() -> Unit
  print(hello())
end
