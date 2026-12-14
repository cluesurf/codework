# Compile to Wasm component: componentize-py -d math.wit -w app componentize add -o add.wasm
def add(a: int, b: int) -> int:
    return a + b


print(add(20, 22))
