(module
  (func $inspectBits (export "inspectBits") (param $value i32) (result i32 i32 i32)
    (i32.popcnt (local.get $value))
    (i32.clz    (local.get $value))
    (i32.rotl   (local.get $value) (i32.const 4)))

  (func (export "example") (result i32 i32 i32)
    ;; Returns (6, 24, 0x00000F50)
    (call $inspectBits (i32.const 0x000000F5)))
)
