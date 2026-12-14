(module
  (func $sumTo (export "sumTo") (param $number i64) (param $accumulator i64) (result i64)
    (if (result i64)
      (i64.le_s (local.get $number) (i64.const 0))
      (then (local.get $accumulator))
      (else
        (return_call $sumTo
          (i64.sub (local.get $number) (i64.const 1))
          (i64.add (local.get $accumulator) (local.get $number))))))

  (func (export "example") (result i64)
    (call $sumTo (i64.const 100000) (i64.const 0)))
)
