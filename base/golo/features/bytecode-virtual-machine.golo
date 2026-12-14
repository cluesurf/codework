module demo.Hello

# Compile to portable JVM .class bytecode: golo compile hello.golo
# Run on the JVM: golo run --module demo.Hello
function main = |args| {
  println("Hello, Ada!")
}
