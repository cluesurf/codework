(module
  ;; WebAssembly validates strictly nested block/loop/if regions before execution.
  ;; Irreducible jumps into the middle of a loop are unrepresentable and rejected.
  (func (export "sumEvenUpTo") (param $limit i32) (result i32)
    (local $index i32)
    (local $sum i32)
    (block $exit
      (loop $continue
        (br_if $exit (i32.gt_s (local.get $index) (local.get $limit)))
        (if (i32.eqz (i32.and (local.get $index) (i32.const 1)))
          (then
            (local.set $sum (i32.add (local.get $sum) (local.get $index)))))
        (local.set $index (i32.add (local.get $index) (i32.const 1)))
        (br $continue)))
    (local.get $sum))
)
