(module
  ;; Ahead-of-time compilers (wasmtime compile, wasmer create-exe, wasm2c)
  ;; lower this WASI module directly to native machine code with zero JIT warmup.
  (import "wasi_snapshot_preview1" "fd_write"
    (func $fd_write (param i32 i32 i32 i32) (result i32)))

  (memory (export "memory") 1)
  (data (i32.const 16) "Hello, Ada!\n")

  (func $hello (export "hello")
    (i32.store (i32.const 0) (i32.const 16))
    (i32.store (i32.const 4) (i32.const 12))
    (drop (call $fd_write (i32.const 1) (i32.const 0) (i32.const 1) (i32.const 32))))

  (func (export "_start")
    (call $hello))
)
