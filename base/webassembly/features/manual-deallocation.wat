(module
  (memory 1)
  (global $heap_top (mut i32) (i32.const 64))
  (global $live_bytes (mut i32) (i32.const 0))

  (func $allocate (param $bytes i32) (result i32)
    (local $pointer i32)
    (local.set $pointer (global.get $heap_top))
    (global.set $heap_top (i32.add (local.get $pointer) (local.get $bytes)))
    (global.set $live_bytes (i32.add (global.get $live_bytes) (local.get $bytes)))
    (local.get $pointer))

  (func $deallocate (param $pointer i32) (param $bytes i32)
    (global.set $heap_top (local.get $pointer))
    (global.set $live_bytes (i32.sub (global.get $live_bytes) (local.get $bytes))))

  (func (export "sumAndFree") (result i32 i32)
    (local $pointer i32) (local $sum i32)
    (local.set $pointer (call $allocate (i32.const 16)))
    (i32.store offset=0 (local.get $pointer) (i32.const 5))
    (i32.store offset=4 (local.get $pointer) (i32.const 10))
    (i32.store offset=8 (local.get $pointer) (i32.const 15))
    (i32.store offset=12 (local.get $pointer) (i32.const 20))
    (local.set $sum
      (i32.add (i32.add (i32.load offset=0 (local.get $pointer)) (i32.load offset=4 (local.get $pointer)))
               (i32.add (i32.load offset=8 (local.get $pointer)) (i32.load offset=12 (local.get $pointer)))))
    (call $deallocate (local.get $pointer) (i32.const 16))
    (local.set $pointer (i32.const 0)) ;; null out freed pointer
    (local.get $sum)
    (global.get $live_bytes))
)
