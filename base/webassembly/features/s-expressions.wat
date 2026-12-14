(module
  (func $factorial (export "factorial") (param $number i32) (result i32)
    (if (result i32)
      (i32.le_s (local.get $number) (i32.const 1))
      (then (i32.const 1))
      (else
        (i32.mul
          (local.get $number)
          (call $factorial (i32.sub (local.get $number) (i32.const 1)))))))

  (func (export "example") (result i32)
    (call $factorial (i32.const 5)))
)
