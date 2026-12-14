"Compile and run Smalltalk images on WebAssembly via SqueakJS/Wasm VM or PharoJS."
Object subclass: WasmAdder [
    WasmAdder class >> add: first to: second [
        ^first + second
    ]
]

Eval [
    Transcript show: (WasmAdder add: 20 to: 22) printString; cr.
]
