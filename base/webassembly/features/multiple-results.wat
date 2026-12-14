(module
  (func $divmod (export "divmod")
    (param $dividend i32) (param $divisor i32)
    (result i32 i32)
    (i32.div_s (local.get $dividend) (local.get $divisor))
    (i32.rem_s (local.get $dividend) (local.get $divisor)))

  (func (export "example") (result i32 i32)
    (call $divmod (i32.const 17) (i32.const 5)))
)
