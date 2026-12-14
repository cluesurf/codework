(module
  (func $lineTotal (export "lineTotal")
    (param $unitPrice i32) (param $quantity i32) (result i32)
    (i32.mul (local.get $unitPrice) (local.get $quantity)))

  (func (export "example") (result i32)
    (call $lineTotal (i32.const 15) (i32.const 3)))
)
