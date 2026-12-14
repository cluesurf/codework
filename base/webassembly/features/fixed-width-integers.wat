(module
  (memory 1)

  (func (export "fixedWidths") (result i32 i32 i64 i32 i32 i32)
    ;; Store exact fixed-width integers: 1-byte Int8, 2-byte UInt16, 8-byte Int64.
    (i32.store8  (i32.const 0) (i32.const 127))
    (i32.store16 (i32.const 2) (i32.const 65535))
    (i64.store   (i32.const 8) (i64.const 1000000000000))
    ;; Return (small, port, counter) followed by byte widths (1, 2, 8).
    (i32.load8_s  (i32.const 0))
    (i32.load16_u (i32.const 2))
    (i64.load     (i32.const 8))
    (i32.const 1)
    (i32.const 2)
    (i32.const 8))
)
