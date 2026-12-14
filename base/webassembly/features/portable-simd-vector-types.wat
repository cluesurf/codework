(module
  (func $addVectors (result v128)
    (f32x4.add
      (v128.const f32x4 1.0 2.0 3.0 4.0)
      (v128.const f32x4 5.0 6.0 7.0 8.0)))

  (func (export "sumLanes") (result f32 f32 f32 f32)
    (local $sum v128)
    (local.set $sum (call $addVectors))
    (f32x4.extract_lane 0 (local.get $sum)) ;; 6.0
    (f32x4.extract_lane 1 (local.get $sum)) ;; 8.0
    (f32x4.extract_lane 2 (local.get $sum)) ;; 10.0
    (f32x4.extract_lane 3 (local.get $sum))) ;; 12.0
)
