(module
  (func (export "exitOuterWithBr1") (result i32)
    (block (result i32)        ;; depth 1 from inner block
      (block                   ;; depth 0 from inner block
        (br 1 (i32.const 99))) ;; skips trailing outer statement and returns 99
      (i32.const 10)))

  (func (export "exitInnerWithBr0") (result i32)
    (block (result i32)        ;; depth 1 from inner block
      (block                   ;; depth 0 from inner block
        (br 0))                ;; exits inner block only
      (i32.const 10)))         ;; trailing outer statement runs and returns 10
)
