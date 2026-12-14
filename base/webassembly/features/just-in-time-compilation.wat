(module
  ;; Hot arithmetic loop compiled to native machine code by tiered Wasm JIT runtimes.
  (func $sumStep (export "sum_step") (param $limit i64) (result i64)
    (local $index i64)
    (local $total i64)
    (local.set $index (i64.const 1))
    (block $done
      (loop $next
        (br_if $done (i64.gt_s (local.get $index) (local.get $limit)))
        (local.set $total (i64.add (local.get $total) (local.get $index)))
        (local.set $index (i64.add (local.get $index) (i64.const 1)))
        (br $next)))
    (local.get $total))

  (func (export "warmup") (result i64)
    (call $sumStep (i64.const 100000)))
)
