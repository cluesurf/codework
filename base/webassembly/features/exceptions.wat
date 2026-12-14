(module
  (memory 1)
  (data (i32.const 0) "12")
  (data (i32.const 8) "-4")
  (tag $non_positive (param i32))

  (func $parsePositive (param $pointer i32) (param $length i32) (result i32)
    (local $index i32) (local $value i32) (local $digit i32)
    (if (i32.eq (i32.load8_u (local.get $pointer)) (i32.const 45))
      (then (throw $non_positive (i32.const -1))))
    (loop $digits
      (local.set $digit (i32.load8_u (i32.add (local.get $pointer) (local.get $index))))
      (local.set $value
        (i32.add (i32.mul (local.get $value) (i32.const 10))
                 (i32.sub (local.get $digit) (i32.const 48))))
      (local.set $index (i32.add (local.get $index) (i32.const 1)))
      (br_if $digits (i32.lt_u (local.get $index) (local.get $length))))
    (if (i32.le_s (local.get $value) (i32.const 0))
      (then (throw $non_positive (local.get $value))))
    (local.get $value))

  (func $safePositive (export "safePositive") (param $pointer i32) (param $length i32) (result i32)
    (block $caught (result i32)
      (try_table (result i32) (catch $non_positive $caught)
        (return (call $parsePositive (local.get $pointer) (local.get $length)))))
    (drop)
    (i32.const 0))

  (func (export "testValid") (result i32) (call $safePositive (i32.const 0) (i32.const 2)))
  (func (export "testInvalid") (result i32) (call $safePositive (i32.const 8) (i32.const 2)))
)
