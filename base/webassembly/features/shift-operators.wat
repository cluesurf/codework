(module
  (func (export "shiftDemo") (result i32 i32 i32)
    (i32.shl   (i32.const 3)   (i32.const 2)) ;; 12
    (i32.shr_s (i32.const -16) (i32.const 2)) ;; -4 (arithmetic shift preserves sign)
    (i32.shr_u (i32.const -16) (i32.const 2))) ;; 1073741820 (logical shift fills zeros)
)
