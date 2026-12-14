# MicroPython WebAssembly port (ports/webassembly -> micropython.wasm):
# Load via @micropython/micropython-webassembly-pyscript and invoke:
#   mp.globals.get("add")(20, 22) -> 42
def add(a, b):
    return a + b


if __name__ == "__main__":
    print(add(20, 22))
