(module
  (global $fuel (mut i32) (i32.const 500))

  (func $charge (param $cost i32)
    (if (i32.lt_u (global.get $fuel) (local.get $cost))
      (then (unreachable))) ;; deterministic out-of-fuel trap
    (global.set $fuel (i32.sub (global.get $fuel) (local.get $cost))))

  (func (export "spin") (param $iterations i32) (result i32)
    (local $index i32) (local $total i32)
    (block $done
      (loop $step
        (call $charge (i32.const 5))
        (br_if $done (i32.ge_u (local.get $index) (local.get $iterations)))
        (local.set $total (i32.add (local.get $total) (local.get $index)))
        (local.set $index (i32.add (local.get $index) (i32.const 1)))
        (br $step)))
    (local.get $total))

  (func (export "fuelRemaining") (result i32)
    (global.get $fuel))
)
