(module
  ;; Foreign function declaration linked from the host libc module.
  (import "libc" "abs" (func $c_abs (param i32) (result i32)))

  (func (export "example") (result i32 i32)
    (call $c_abs (i32.const -42)) ;; 42
    (call $c_abs (i32.const 17))) ;; 17
)
