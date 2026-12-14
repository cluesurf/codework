(module
  ;; Portable .wasm bytecode module using WASI preview1 fd_write for stdout.
  (import "wasi_snapshot_preview1" "fd_write"
    (func $fd_write (param i32 i32 i32 i32) (result i32)))

  (memory (export "memory") 1)
  (data (i32.const 8) "Hello, Ada!\n")

  (func (export "_start")
    (i32.store (i32.const 0) (i32.const 8))  ;; iov.buf pointer
    (i32.store (i32.const 4) (i32.const 12)) ;; iov.len = 12 bytes
    (drop (call $fd_write (i32.const 1) (i32.const 0) (i32.const 1) (i32.const 24))))
)
