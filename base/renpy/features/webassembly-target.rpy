# Packaged to WebAssembly via Ren'Py's Web build target (renpyweb).
init python:
    def add(a, b):
        return a + b

label start:
    $ answer = add(20, 22)
    "Wasm result: [answer]"
    return
