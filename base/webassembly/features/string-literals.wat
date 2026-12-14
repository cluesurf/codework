(module
  (memory (export "memory") 1)
  (data (i32.const 0) "Hello, \"world\"\n")
  (global $greeting_length i32 (i32.const 15))

  (func (export "greetingLength") (result i32)
    (global.get $greeting_length))

  (func (export "byteAt") (param $index i32) (result i32)
    (i32.load8_u (local.get $index)))

  (func (export "hasQuoteAndNewline") (result i32)
    (i32.and
      (i32.eq (i32.load8_u (i32.const 7)) (i32.const 0x22))
      (i32.eq (i32.load8_u (i32.const 14)) (i32.const 0x0a))))
)
