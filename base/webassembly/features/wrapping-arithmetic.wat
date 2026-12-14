(module
  ;; WebAssembly integer instructions wrap modulo 2^N without trapping.
  (func $wrappingAdd (export "wrappingAdd") (param $left i32) (param $right i32) (result i32)
    (i8x16.extract_lane_u 0
      (i8x16.add
        (i8x16.splat (local.get $left))
        (i8x16.splat (local.get $right)))))

  (func $wrappingSub (export "wrappingSub") (param $left i32) (param $right i32) (result i32)
    (i8x16.extract_lane_u 0
      (i8x16.sub
        (i8x16.splat (local.get $left))
        (i8x16.splat (local.get $right)))))

  (func (export "example") (result i32 i32)
    (call $wrappingAdd (i32.const 250) (i32.const 10)) ;; 4
    (call $wrappingSub (i32.const 2) (i32.const 5)))   ;; 253
)
