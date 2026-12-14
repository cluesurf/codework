(module
  (func $circleArea (export "circleArea") (param $radius f64) (result f64)
    (f64.mul
      (f64.mul (f64.const 3.141592653589793) (local.get $radius))
      (local.get $radius)))

  (func (export "positiveInfinity") (result f64)
    (f64.div (f64.const 1.0) (f64.const 0.0)))

  (func (export "isNanSelfInequal") (result i32)
    (local $value f64)
    (local.set $value (f64.div (f64.const 0.0) (f64.const 0.0)))
    (f64.ne (local.get $value) (local.get $value)))

  (func (export "exampleArea") (result f64)
    (call $circleArea (f64.const 2.5)))
)
