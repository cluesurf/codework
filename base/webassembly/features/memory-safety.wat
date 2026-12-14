(module
  ;; Linear memory is bounds-checked on every load/store and isolated from the call stack.
  (memory 1)
  (data (i32.const 0) "\02\00\00\00\04\00\00\00\06\00\00\00")
  (global $length (mut i32) (i32.const 3))

  (func $sumSlice (export "sumSlice") (param $pointer i32) (param $count i32) (result i32)
    (local $index i32) (local $sum i32)
    (block $done
      (loop $next
        (br_if $done (i32.ge_u (local.get $index) (local.get $count)))
        (local.set $sum
          (i32.add (local.get $sum)
            (i32.load (i32.add (local.get $pointer) (i32.shl (local.get $index) (i32.const 2))))))
        (local.set $index (i32.add (local.get $index) (i32.const 1)))
        (br $next)))
    (local.get $sum))

  (func $push (export "push") (param $value i32) (result i32)
    (i32.store (i32.shl (global.get $length) (i32.const 2)) (local.get $value))
    (global.set $length (i32.add (global.get $length) (i32.const 1)))
    (global.get $length))

  (func (export "example") (result i32 i32)
    (call $sumSlice (i32.const 0) (global.get $length))
    (call $push (i32.const 8)))
)
