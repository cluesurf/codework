NB. Library: J Playground compiles the J engine via Emscripten to j.wasm.
NB. Exported J verbs run inside WebAssembly via jdo('20 add 22') -> 42.
add =: +

result =: 20 add 22   NB. 42
ok =: result = 42
