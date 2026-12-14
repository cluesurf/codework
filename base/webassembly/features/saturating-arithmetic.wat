(module
  ;; WebAssembly SIMD provides built-in saturating 8-bit arithmetic instructions.
  (func $saturatingAdd (export "saturatingAdd") (param $left i32) (param $right i32) (result i32)
    (i8x16.extract_lane_u 0
      (i8x16.add_sat_u
        (i8x16.splat (local.get $left))
        (i8x16.splat (local.get $right)))))

  (func $saturatingSub (export "saturatingSub") (param $left i32) (param $right i32) (result i32)
    (i8x16.extract_lane_u 0
      (i8x16.sub_sat_u
        (i8x16.splat (local.get $left))
        (i8x16.splat (local.get $right)))))

  (func (export "example") (result i32 i32)
    (call $saturatingAdd (i32.const 250) (i32.const 20)) ;; 255
    (call $saturatingSub (i32.const 5) (i32.const 12)))  ;; 0
)
