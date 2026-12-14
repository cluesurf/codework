(module
  ;; WasmGC structs live on the host tracing GC heap so orphan cycles are reclaimed automatically.
  (type $Node (struct (field $tag i32) (field $next (mut (ref null $Node)))))

  (func (export "traceLiveChain") (result i32)
    (local $head (ref $Node))
    (local $orphanA (ref null $Node))
    (local $orphanB (ref null $Node))

    ;; Reachable chain: head (1) -> middle (2) -> tail (3)
    (local.set $head
      (struct.new $Node (i32.const 1)
        (struct.new $Node (i32.const 2)
          (struct.new $Node (i32.const 3) (ref.null $Node)))))

    ;; Unreachable orphan cycle: orphanA <-> orphanB
    (local.set $orphanA (struct.new $Node (i32.const 90) (ref.null $Node)))
    (local.set $orphanB (struct.new $Node (i32.const 91) (local.get $orphanA)))
    (struct.set $Node $next (local.get $orphanA) (local.get $orphanB))
    (local.set $orphanA (ref.null $Node))
    (local.set $orphanB (ref.null $Node))

    ;; Reachable tail remains intact (returns 3) while orphan cycle is eligible for tracing GC.
    (struct.get $Node $tag
      (struct.get $Node $next
        (struct.get $Node $next (local.get $head)))))
)
