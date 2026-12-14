(module
  ;; Doubles the provided 32-bit integer input.
  (func (export "doubleValue") (param $number i32) (result i32)
    (i32.mul (local.get $number) (i32.const 2)) ;; multiply input by 2
  )
)
