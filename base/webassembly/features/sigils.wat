(module
  ;; Every symbolic identifier in WAT starts with the '$' sigil.
  (type $Scores (array i32))
  (type $Meta (struct (field $active i32)))

  (func (export "summarizeSigils") (result i32)
    (local $count i32)
    (local $scores (ref $Scores))
    (local $meta (ref $Meta))
    (local.set $count (i32.const 2))
    (local.set $scores (array.new_fixed $Scores 2 (i32.const 10) (i32.const 20)))
    (local.set $meta (struct.new $Meta (i32.const 1)))
    (drop (struct.get $Meta $active (local.get $meta)))
    (i32.add (local.get $count) (array.len (local.get $scores))))
)
