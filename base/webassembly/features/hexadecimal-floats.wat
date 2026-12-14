(module
  (global $exact_half_plus f64 (f64.const 0x1.8p-1))
  (global $exact_sixteen f64 (f64.const 0x1.0p4))

  (func (export "exactHalfPlus") (result f64)
    (global.get $exact_half_plus))

  (func (export "equalsThreeQuarters") (result i32)
    (f64.eq (global.get $exact_half_plus) (f64.const 0.75)))

  (func (export "exactSixteen") (result f64)
    (global.get $exact_sixteen))
)
