(module
  (type $Bytes (array i8))
  (type $Metrics (struct
    (field $count i32)
    (field $ratio f64)
    (field $active i32)
    (field $label (ref null $Bytes))))

  (func (export "defaultMetrics") (result i32 f64 i32 i32)
    ;; struct.new_default zero-initializes every field deterministically.
    (local $metrics (ref $Metrics))
    (local.set $metrics (struct.new_default $Metrics))
    (struct.get $Metrics $count (local.get $metrics))
    (struct.get $Metrics $ratio (local.get $metrics))
    (struct.get $Metrics $active (local.get $metrics))
    (ref.is_null (struct.get $Metrics $label (local.get $metrics))))
)
