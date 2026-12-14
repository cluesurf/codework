# Starlark compiles source modules to portable bytecode executed on the Starlark VM
# (Bazel JVM bytecode evaluator, starlark-go VM, or starlark-rust bytecode evaluator).
def hello():
    print("Hello, Ada!")

hello()
